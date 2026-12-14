% ============================================================
% สัปดาห์ 3 — ตารางสอบปลายภาค v2a: "ไม่ให้นิสิตสอบ 2 วิชาในวันเดียว" แบบบังคับ (hard)
%   minizinc 03_exam_day_hard.mzn 02_exam.dzn   → UNSATISFIABLE
% ============================================================
enum COURSE;                                   % รายชื่อวิชามาจาก .dzn
int: n_students;
int: n_days;
set of int: STUDENT = 1..n_students;
set of int: DAY     = 1..n_days;
set of int: SLOT    = 1..2 * n_days;           % คาบ 2d-1 = เช้า, 2d = บ่าย ของวันที่ d

array[STUDENT, COURSE] of 0..1: enroll;

array[COURSE] of var SLOT: slot;

constraint forall(c1, c2 in COURSE
                  where c1 < c2 /\
                        exists(s in STUDENT)(enroll[s,c1] = 1 /\ enroll[s,c2] = 1))(
  slot[c1] != slot[c2]
);

% วันสอบของแต่ละวิชา (คาบ 1,2 → วัน 1; คาบ 3,4 → วัน 2; ...)
array[COURSE] of var DAY: day;
constraint forall(c in COURSE)(day[c] = (slot[c] + 1) div 2);

% bool2int(true) = 1, bool2int(false) = 0 → ใช้นับว่ามีกี่วิชาที่เงื่อนไขเป็นจริง
array[STUDENT, DAY] of var 0..2*n_days: n_exam;
constraint forall(s in STUDENT, d in DAY)(
  n_exam[s,d] = sum(c in COURSE where enroll[s,c] = 1)(bool2int(day[c] = d))
);

% hard: นิสิตทุกคนสอบไม่เกินวันละ 1 วิชา
constraint forall(s in STUDENT, d in DAY)(n_exam[s,d] <= 1);

solve satisfy;
