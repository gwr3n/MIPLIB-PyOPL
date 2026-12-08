import json
import math
import re
from pathlib import Path, PurePosixPath


ROOT = Path(__file__).resolve().parent
STATISTICS_PATH = ROOT.parent / "PyOPL-models" / "GENERATION_STATISTICS.md"
BATCH_PATH = ROOT / "batch.json"
REPORT_PATH = ROOT / "BATCH_RESULTS_REPORT.md"
BENCHMARK_ROOT = ROOT.parent / "MIPLIB-NL"
COMPARISON_TOLERANCE = {"rel_tol": 1e-6, "abs_tol": 1e-6}
NONCOMPARABLE_NOTE = re.compile(
    r"\b(?:illustrative|incomplete|remains outstanding|pending)\b",
    re.IGNORECASE,
)


def parse_generation_statistics(path):
    instances = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.startswith("| `"):
            continue

        cells = [cell.strip() for cell in line.strip().strip("|").split("|", 5)]
        if len(cells) < 5:
            continue

        name = cells[0].strip("`")
        try:
            recompiles = int(cells[3])
        except ValueError:
            continue

        instances[name] = {
            "generated": cells[1].casefold() == "yes",
            "compiled": cells[2].casefold() == "passed",
            "recompiles": recompiles,
            "elapsed": cells[4],
            "notes": cells[5] if len(cells) > 5 else "",
        }
    return instances


def discard_solution_members(pairs):
    return {key: value for key, value in pairs if key != "solution"}


def load_batch_results(path):
    with path.open(encoding="utf-8") as file:
        batch = json.load(file, object_pairs_hook=discard_solution_members)

    if not isinstance(batch.get("instances"), list):
        raise ValueError(f"{path} does not contain an instances array")

    results = {}
    for item in batch["instances"]:
        model = item.get("model")
        if not isinstance(model, str):
            continue
        name = PurePosixPath(model).stem
        if name in results:
            raise ValueError(f"Duplicate batch result for {name}")
        results[name] = {
            "status": item.get("status"),
            "objective": item.get("objective_value"),
        }
    return results


def as_finite_number(value):
    if isinstance(value, bool):
        return None
    if not isinstance(value, (int, float, str)):
        return None
    try:
        number = float(value)
    except ValueError:
        return None
    return number if math.isfinite(number) else None


def format_number(value):
    return f"{value:.12g}"


def benchmark_reference(name):
    path = BENCHMARK_ROOT / name / "instance.json"
    if not path.is_file():
        return None, None
    with path.open(encoding="utf-8") as file:
        instance = json.load(file)
    raw_value = instance.get("optimal_value")
    if raw_value is None:
        return None, None
    return as_finite_number(raw_value), str(raw_value)


def make_report():
    generation = parse_generation_statistics(STATISTICS_PATH)
    batch = load_batch_results(BATCH_PATH)
    rows = []
    omissions = {
        "Failed generations": 0,
        "Interrupted solves": 0,
        "Timed-out solves": 0,
        "Missing batch results": 0,
        "Other non-optimal solves": 0,
    }

    for name, details in generation.items():
        if not details["generated"] or not details["compiled"]:
            omissions["Failed generations"] += 1
            continue

        result = batch.get(name)
        if result is None:
            omissions["Missing batch results"] += 1
            continue
        status = result["status"]
        if status not in {"OPTIMAL", "INFEASIBLE"}:
            if status == "INTERRUPTED":
                omissions["Interrupted solves"] += 1
            elif status in {"TIME_LIMIT", "TIMEOUT", "TIMED_OUT", "TIME_OUT"}:
                omissions["Timed-out solves"] += 1
            else:
                omissions["Other non-optimal solves"] += 1
            continue

        reference, reference_text = benchmark_reference(name)
        objective = None
        if status == "OPTIMAL":
            objective = as_finite_number(result["objective"])
            if objective is None:
                raise ValueError(
                    f"{name} has OPTIMAL status but no finite objective_value"
                )

        if NONCOMPARABLE_NOTE.search(details["notes"]):
            comparison = "Not comparable (incomplete/illustrative data)"
        elif reference_text is None:
            comparison = "Reference unavailable"
        elif status == "INFEASIBLE" and reference_text.casefold() in {
            "infeasible",
            "impossible",
        }:
            comparison = "Infeasibility match"
        elif status == "INFEASIBLE" and reference is not None:
            comparison = "Mismatch (solver infeasible; benchmark has finite optimum)"
        elif status == "INFEASIBLE":
            comparison = "Reference is non-numeric"
        elif reference is None:
            comparison = "Mismatch (benchmark says infeasible)"
        elif math.isclose(objective, reference, **COMPARISON_TOLERANCE):
            comparison = "Match"
        else:
            comparison = "Mismatch"

        rows.append((name, details, status, objective, reference_text, comparison))

    counts = {
        "Objective matches": sum(row[5] == "Match" for row in rows),
        "Objective mismatches": sum(row[5] == "Mismatch" for row in rows),
        "Infeasibility matches": sum(row[5] == "Infeasibility match" for row in rows),
        "Feasibility mismatches": sum(row[5].startswith("Mismatch (") for row in rows),
        "Not comparable": sum(row[5].startswith("Not comparable") for row in rows),
        "Reference unavailable": sum(row[5] == "Reference unavailable" for row in rows),
        "Reference non-numeric": sum(
            row[5] == "Reference is non-numeric" for row in rows
        ),
    }
    omitted = sum(omissions.values())
    average_recompiles = (
        sum(row[1]["recompiles"] for row in rows) / len(rows) if rows else None
    )
    pass_at_1_denominator = len(rows)
    pass_at_1_matches = counts["Objective matches"] + counts["Infeasibility matches"]
    pass_at_1 = (
        pass_at_1_matches / pass_at_1_denominator
        if pass_at_1_denominator > 0
        else None
    )
    pass_at_1_text = (
        "N/A"
        if pass_at_1 is None
        else f"{pass_at_1:.2%} ({pass_at_1_matches} / {pass_at_1_denominator})"
    )

    lines = [
        "# Generated Instance Solve Validation",
        "",
        "Only instances marked generated and successfully compiled in "
        "[GENERATION_STATISTICS.md](../PyOPL-models/GENERATION_STATISTICS.md), with an "
        "`OPTIMAL` or `INFEASIBLE` status in `batch.json`, are listed. Infeasible "
        "results are checked against the benchmark metadata; failed or incomplete "
        "generation, interruptions, time limits, and missing batch results are "
        "omitted.",
        "",
        "The elapsed time is copied from the generation ledger (time to first "
        "successful compile; parenthesized compiler runtimes are retained where "
        "recorded). Optimal objective values are compared with "
        "`../MIPLIB-NL/<instance>/"
        "instance.json` using relative and absolute tolerances of 1e-6. An "
        "`INFEASIBLE` result matches a benchmark reference marked `infeasible` or "
        "`impossible`; an infeasible solve against a finite benchmark optimum is "
        "reported as a feasibility mismatch. "
        "Instances whose ledger notes identify illustrative or incomplete data are "
        "shown as not comparable.",
        "",
        "Pass@1 counts objective-value matches and benchmark-confirmed "
        "infeasibility matches over all listed instances; instances marked not "
        "comparable remain in the denominator.",
        "",
        "## Summary",
        "",
        "Indented rows beneath **Omitted total** break down that total; their "
        "counts sum to it.",
        "",
        "| Metric | Value |",
        "| --- | ---: |",
        f"| Listed instances | {len(rows)} |",
        f"| Pass@1 | {pass_at_1_text} |",
        f"| Average recompiles per listed instance | "
        f"{'N/A' if average_recompiles is None else f'{average_recompiles:.2f}'} |",
        f"| Objective matches | {counts['Objective matches']} |",
        f"| Objective mismatches | {counts['Objective mismatches']} |",
        f"| Infeasibility matches benchmark | {counts['Infeasibility matches']} |",
        f"| Feasibility mismatches | {counts['Feasibility mismatches']} |",
        f"| Not comparable (incomplete/illustrative data) | {counts['Not comparable']} |",
        f"| Benchmark reference unavailable | {counts['Reference unavailable']} |",
        f"| Non-numeric benchmark reference | {counts['Reference non-numeric']} |",
        f"| Omitted total | {omitted} |",
        f"| &nbsp;&nbsp;Failed generations | {omissions['Failed generations']} |",
        f"| &nbsp;&nbsp;Interrupted solves | {omissions['Interrupted solves']} |",
        f"| &nbsp;&nbsp;Timed-out solves | {omissions['Timed-out solves']} |",
        f"| &nbsp;&nbsp;Missing batch results | {omissions['Missing batch results']} |",
        f"| &nbsp;&nbsp;Other non-optimal solves | {omissions['Other non-optimal solves']} |",
        "",
        "## Per-instance results",
        "",
        "| Instance | Recompiles | Time to first successful compile | Batch status | Batch objective | Benchmark optimal value | Comparison |",
        "| --- | ---: | --- | --- | ---: | ---: | --- |",
    ]

    for name, details, status, objective, reference, comparison in rows:
        ref_text = "N/A" if reference is None else reference.replace("|", "\\|")
        objective_text = "N/A" if objective is None else format_number(objective)
        lines.append(
            f"| `{name}` | {details['recompiles']} | {details['elapsed']} | "
            f"{status} | {objective_text} | {ref_text} | {comparison} |"
        )

    REPORT_PATH.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(
        f"Wrote {REPORT_PATH.name}: {len(rows)} listed, "
        f"{counts['Objective matches']} objective matches, "
        f"{counts['Infeasibility matches']} infeasibility matches, "
        f"{counts['Not comparable']} not comparable, {omitted} omitted."
    )


if __name__ == "__main__":
    make_report()
