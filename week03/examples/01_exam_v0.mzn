% ============================================================
% สัปดาห์ 3 — ตารางสอบปลายภาค v0: ใช้ความรู้สัปดาห์ 1–2 (เลขแทนวิชา)
%   minizinc 01_exam_v0.mzn 01_exam_v0.dzn
% ============================================================
int: n_courses;
int: n_students;
int: n_days;
set of int: COURSE  = 1..n_courses;
set of int: STUDENT = 1..n_students;
set of int: SLOT    = 1..2 * n_days;           % คาบสอบ: วันละ 2 คาบ

array[STUDENT, COURSE] of 0..1: enroll;        % 1 = นิสิต s ลงวิชา c

% ตัดสินใจ: วิชา c สอบคาบไหน
array[COURSE] of var SLOT: slot;

% วิชาที่มีนิสิตลงร่วมกันอย่างน้อย 1 คน ห้ามสอบคาบเดียวกัน
constraint forall(c1, c2 in COURSE
                  where c1 < c2 /\
                        exists(s in STUDENT)(enroll[s,c1] = 1 /\ enroll[s,c2] = 1))(
  slot[c1] != slot[c2]
);

% คณะอยากให้สอบเสร็จเร็วที่สุด
var SLOT: last_slot;
constraint forall(c in COURSE)(slot[c] <= last_slot);
solve minimize last_slot;

output ["slot = \(slot)\n", "last_slot = \(last_slot)\n"];
