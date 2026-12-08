/*
TPU assignment for computational threads with overlapping service
dependencies. Each thread may be assigned to at most one TPU or remain in the
standard CPU pool. Threads assigned for a given service must all use the same
TPU; other service threads may remain on the CPU pool.
*/

//-------------------------
// Dimensions and membership data
//-------------------------

int nThreads = ...;
int nServices = ...;
int nTPUs = ...;
int tpuCapacity = ...;

range Threads = 0..nThreads-1;
range Services = 0..nServices-1;
range TPUs = 1..nTPUs;

tuple ServiceThread {
  int serviceId;
  int threadId;
};
{ServiceThread} ServiceThreads = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean assignThread[Threads][TPUs];
dvar boolean serviceTPU[Services][TPUs];

//-------------------------
// Objective: maximize threads assigned to TPUs
//-------------------------

maximize MaximumTPUAssignments:
  sum(t in Threads, p in TPUs) assignThread[t][p];

//-------------------------
// Constraints
//-------------------------

subject to {
  // A thread may use at most one TPU; unassigned threads remain on CPUs.
  forall(t in Threads)
    AtMostOneTPUPerThread:
      sum(p in TPUs) assignThread[t][p] <= 1;

  // Enforce each TPU's concurrency limit.
  forall(p in TPUs)
    TPUConcurrencyLimit:
      sum(t in Threads) assignThread[t][p] <= tpuCapacity;

  // Every service designates at most one TPU for its assigned threads.
  forall(s in Services)
    OneTPUPerService:
      sum(p in TPUs) serviceTPU[s][p] <= 1;

  // A thread supporting a service may use only that service's designated TPU.
  forall(member in ServiceThreads, p in TPUs)
    ServiceTPUConsistency:
      assignThread[member.threadId][p] <= serviceTPU[member.serviceId][p];
}
