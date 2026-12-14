% ============================================================
% สัปดาห์ 3 — ตารางสอบปลายภาค v1: ใช้ enum แทนเลขวิชา
%   minizinc 02_exam_enum.mzn 02_exam.dzn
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

var SLOT: last_slot;
constraint forall(c in COURSE)(slot[c] <= last_slot);
solve minimize last_slot;

% แสดงเป็นตาราง: วันละ 2 บรรทัด (เช้า/บ่าย) พร้อมชื่อวิชา
array[1..2] of string: period = ["AM", "PM"];
output [ "Day \(d) " ++ period[p] ++ ": "
         ++ join(", ", [ show(c) | c in COURSE where fix(slot[c]) = 2*(d-1) + p ]) ++ "\n"
       | d in DAY, p in 1..2 ]
    ++ [ "last_slot = \(last_slot)\n" ];
