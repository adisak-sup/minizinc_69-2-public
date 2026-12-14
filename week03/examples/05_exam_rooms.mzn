% ============================================================
% สัปดาห์ 3 — ภาคผนวก: ห้องสอบจุไม่พอ (ต่อจาก v2)
%   minizinc --solver chuffed 05_exam_rooms.mzn 02_exam.dzn
%   seats = 20: total_penalty ยังเป็น 11 · ลองลด seats ต่ำกว่า 17 (ขนาดวิชาที่ใหญ่สุด) จะได้ UNSAT
% ============================================================
enum COURSE;
int: n_students;
int: n_days;
set of int: STUDENT = 1..n_students;
set of int: DAY     = 1..n_days;
set of int: SLOT    = 1..2 * n_days;

array[STUDENT, COURSE] of 0..1: enroll;

array[COURSE] of var SLOT: slot;
array[COURSE] of var DAY:  day;
constraint forall(c in COURSE)(day[c] = (slot[c] + 1) div 2);

% hard: วิชาที่มีนิสิตลงร่วมกัน ห้ามสอบคาบเดียวกัน (เหมือน v1)
constraint forall(c1, c2 in COURSE
                  where c1 < c2 /\
                        exists(s in STUDENT)(enroll[s,c1] = 1 /\ enroll[s,c2] = 1))(
  slot[c1] != slot[c2]
);

% ห้องสอบรวมทั้งอาคารจุได้ seats ที่นั่งต่อคาบ
int: seats = 20;
array[COURSE] of int: size = [ sum(s in STUDENT)(enroll[s,c]) | c in COURSE ];
constraint forall(t in SLOT)(
  sum(c in COURSE)(size[c] * bool2int(slot[c] = t)) <= seats
);

% นับว่านิสิต s สอบกี่วิชาในวัน d
array[STUDENT, DAY] of var 0..2: n_exam;       % วันละ 2 คาบ จึงสอบได้มากสุด 2 วิชา
constraint forall(s in STUDENT, d in DAY)(
  n_exam[s,d] = sum(c in COURSE where enroll[s,c] = 1)(bool2int(day[c] = d))
);

% soft: สอบวันเดียวกันเกิน 1 วิชา → เสีย 1 คะแนนต่อวิชาที่เกิน
array[STUDENT, DAY] of var 0..1: penalty;
constraint forall(s in STUDENT, d in DAY)(
  penalty[s,d] = if n_exam[s,d] >= 2 then n_exam[s,d] - 1 else 0 endif
);

var int: total_penalty;
constraint total_penalty = sum(s in STUDENT, d in DAY)(penalty[s,d]);
solve minimize total_penalty;

array[1..2] of string: period = ["AM", "PM"];
output [ "Day \(d) " ++ period[p] ++ ": "
         ++ join(", ", [ show(c) | c in COURSE where fix(slot[c]) = 2*(d-1) + p ]) ++ "\n"
       | d in DAY, p in 1..2 ]
    ++ [ "2 exams in one day: "
         ++ join(", ", [ "s\(s) (day \(d))" | s in STUDENT, d in DAY where fix(penalty[s,d]) > 0 ])
         ++ "\n",
         "seats used per slot: \([ sum(c in COURSE where fix(slot[c]) = t)(size[c]) | t in SLOT ])\n",
         "total_penalty = \(total_penalty)\n" ];
