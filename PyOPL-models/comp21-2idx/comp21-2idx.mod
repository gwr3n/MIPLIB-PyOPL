/*
Course timetabling with room-capacity shortfall penalties.

Each course receives its required weekly meetings, each meeting occupies one
physical room, and course conflicts and blackout slots are respected. The
objective minimizes capacity shortfalls, missing teaching days, and isolated
curriculum periods.
*/

//-------------------------
// Dimensions and index sets
//-------------------------

int nCourses = ...;
int nDays = ...;
int nPeriodsPerDay = ...;
int nSlots = ...;
int nRooms = ...;
int nCurricula = ...;
int nCapacityPenalties = ...;
int maxRoomsPerSlot = ...;
int weightDaysBelow = ...;
int weightIsolated = ...;

range Courses = 1..nCourses;
range Days = 1..nDays;
range Slots = 1..nSlots;
range Rooms = 1..nRooms;
range Curricula = 1..nCurricula;
range CapacityPenalties = 1..nCapacityPenalties;

//-------------------------
// Input data
//-------------------------

int lectures[Courses] = ...;
int minimumDays[Courses] = ...;
int roomCapacity[Rooms] = ...;
int penaltyCourse[CapacityPenalties] = ...;
int penaltyWeight[CapacityPenalties] = ...;

tuple CurriculumCourse {
  int courseId;
};
{CurriculumCourse} CoursesInCurriculum[Curricula] = ...;

tuple ConflictPair {
  int course1;
  int course2;
};
{ConflictPair} Conflicts = ...;

tuple CourseSlot {
  int courseId;
  int slotId;
};
{CourseSlot} Blackouts = ...;

tuple RoomMember {
  int roomId;
};
{RoomMember} AdequateRooms[CapacityPenalties] = ...;

tuple SlotMember {
  int slotId;
};
{SlotMember} SlotsByDay[Days] = ...;
{SlotMember} AdjacentSlots[Slots] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean scheduled[Courses][Slots];
dvar boolean roomAssignment[Courses][Slots][Rooms];
dvar boolean dayUsed[Courses][Days];
dvar int+ daysBelowMinimum[Courses];
dvar boolean curriculumBusy[Curricula][Slots];
dvar boolean isolatedOccurrence[Curricula][Slots];
dvar boolean capacityShortfall[CapacityPenalties][Slots];

//-------------------------
// Objective: minimize weighted schedule penalties
//-------------------------

minimize TotalPenalty:
    sum(k in CapacityPenalties, t in Slots)
      penaltyWeight[k] * capacityShortfall[k][t]
  + weightDaysBelow * sum(c in Courses) daysBelowMinimum[c]
  + weightIsolated
      * sum(q in Curricula, t in Slots) isolatedOccurrence[q][t];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Schedule the required number of weekly meetings for each course.
  forall(c in Courses)
    RequiredWeeklyMeetings:
      sum(t in Slots) scheduled[c][t] == lectures[c];

  // Give every scheduled meeting exactly one physical classroom.
  forall(c in Courses, t in Slots)
    OneRoomPerMeeting:
      sum(r in Rooms) roomAssignment[c][t][r] == scheduled[c][t];

  // A physical classroom can host at most one meeting in a time slot.
  forall(t in Slots, r in Rooms)
    RoomOccupancy:
      sum(c in Courses) roomAssignment[c][t][r] <= 1;

  // Respect the global simultaneous-class safety limit.
  forall(t in Slots)
    GlobalRoomLimit:
      sum(c in Courses) scheduled[c][t] <= maxRoomsPerSlot;

  // Do not schedule a course during a listed blackout period.
  forall(b in Blackouts)
    BlackoutAvailability:
      scheduled[b.courseId][b.slotId] == 0;

  // Courses sharing students may not meet in the same time slot.
  forall(p in Conflicts, t in Slots)
    CourseConflict:
      scheduled[p.course1][t] + scheduled[p.course2][t] <= 1;

  // Mark a shortfall when the assigned room is below a course's capacity
  // threshold; the threshold penalty is charged for each affected meeting.
  forall(k in CapacityPenalties, t in Slots) {
    CapacityShortfallLower:
      capacityShortfall[k][t] >= scheduled[penaltyCourse[k]][t]
        - sum(r in AdequateRooms[k])
            roomAssignment[penaltyCourse[k]][t][r.roomId];
    CapacityShortfallScheduled:
      capacityShortfall[k][t] <= scheduled[penaltyCourse[k]][t];
    CapacityShortfallRoom:
      capacityShortfall[k][t]
        + sum(r in AdequateRooms[k])
            roomAssignment[penaltyCourse[k]][t][r.roomId] <= 1;
  }

  // Identify each day on which a course has at least one meeting.
  forall(c in Courses, d in Days, s in SlotsByDay[d])
    DayUsedLower:
      dayUsed[c][d] >= scheduled[c][s.slotId];
  forall(c in Courses, d in Days)
    DayUsedUpper:
      dayUsed[c][d]
        <= sum(s in SlotsByDay[d]) scheduled[c][s.slotId];

  // Count any required teaching days that are missing.
  forall(c in Courses) {
    DaysBelowMinimumLower:
      daysBelowMinimum[c]
        >= minimumDays[c] - sum(d in Days) dayUsed[c][d];
    DaysBelowMinimumUpper:
      daysBelowMinimum[c] <= minimumDays[c];
  }

  // Curriculum occupancy is the logical OR of its member course meetings.
  forall(q in Curricula, t in Slots, m in CoursesInCurriculum[q])
    CurriculumBusyLower:
      curriculumBusy[q][t] >= scheduled[m.courseId][t];
  forall(q in Curricula, t in Slots)
    CurriculumBusyUpper:
      curriculumBusy[q][t]
        <= sum(m in CoursesInCurriculum[q]) scheduled[m.courseId][t];

  // Penalize a curriculum period only when it is busy and all adjacent
  // periods in the same day are empty.
  forall(q in Curricula, t in Slots)
    IsolatedRequiresBusy:
      isolatedOccurrence[q][t] <= curriculumBusy[q][t];
  forall(q in Curricula, t in Slots, a in AdjacentSlots[t])
    IsolatedHasNoBusyNeighbor:
      isolatedOccurrence[q][t] + curriculumBusy[q][a.slotId] <= 1;
  forall(q in Curricula, t in Slots)
    IsolatedOccurrenceLower:
      isolatedOccurrence[q][t]
        >= curriculumBusy[q][t]
          - sum(a in AdjacentSlots[t]) curriculumBusy[q][a.slotId];
}
