/*
Generalized assignment model for heterogeneous service agents.

Assign every task to exactly one agent. Each assignment incurs its supplied
task-agent cost and consumes its supplied task-agent resource amount; each
agent's total consumption must remain within that agent's capacity. The
provided cost/resource matrices are used directly, so efficiency is not
reapplied. Priority is not used because the problem statement specifies no
priority-based objective or constraint.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nTasks = ...;
int nAgents = ...;

range Tasks = 1..nTasks;
range Agents = 1..nAgents;

// Cost and resource consumption for assigning task t to agent a.
float assignmentCost[Tasks][Agents] = ...;
int resourceUse[Tasks][Agents] = ...;

// Capacity limit for each agent.
int agentCapacity[Agents] = ...;

//-------------------------
// Decision variables
//-------------------------

// assignTask[t][a] is 1 when task t is assigned to agent a.
dvar boolean assignTask[Tasks][Agents];

//-------------------------
// Objective: minimize total assignment cost
//-------------------------

minimize TotalAssignmentCost:
  sum(t in Tasks, a in Agents)
    assignmentCost[t][a] * assignTask[t][a];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Every task receives exactly one agent.
  forall(t in Tasks)
    AssignEachTask:
      sum(a in Agents) assignTask[t][a] == 1;

  // Total resource use assigned to an agent cannot exceed its capacity.
  forall(a in Agents)
    AgentResourceCapacity:
      sum(t in Tasks) resourceUse[t][a] * assignTask[t][a]
      <= agentCapacity[a];
}