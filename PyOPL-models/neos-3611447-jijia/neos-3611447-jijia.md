# neos-3611447-jijia

Assume you are the operator of a large-scale gas transmission network. The network consists of multiple pipeline segments connecting various nodes. Gas flows through these segments, and the pressure at each node must be maintained within safe operational limits (Table C1). As gas traverses a segment, pressure drops due to friction, modeled by the dynamic constraint: (Pressure_Downstream - Pressure_Upstream) <= Baseline_Drop + (Boost_Gain * Compressor_Status). These parameters are defined in Table C2. To counteract pressure loss, you can activate compressors at specific segments, incurring an operational cost (Table C3). The network is composed of distinct sections linked together, with continuity rules defined in Table C4. There is a fixed base operational cost of C_fixed. Your objective is to determine which compressors to activate to minimize total operational costs while satisfying all pressure and flow constraints.

## Formulation notes

Assumes nonnegative pressure because only upper bounds are supplied; uses compressor activation binaries, segment pressure-drop limits, and C4 continuity. Compressor ID 0 has no activation variable; fixed base cost is included as a constant.
