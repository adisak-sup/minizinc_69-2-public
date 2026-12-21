% ============================================================
% สัปดาห์ 4 v2: บางวิชาต้องการ TA หลายคน -> เปลี่ยนมุมมองเป็น "TA ไปวิชาไหน"
%               + global_cardinality นับจำนวน TA ต่อวิชา
% รัน:  minizinc 05_ta_gcc.mzn ta_apps.dzn ta_need.dzn
% ============================================================
include "globals.mzn";

enum TA;
enum COURSE;
array[int] of tuple(TA, COURSE, 1..3): apps;
array[COURSE] of int: need;                      % วิชา c ต้องการ TA กี่คน

array[int, 1..3] of int: app_table =
  array2d(index_set(apps), 1..3,
          [ v | a in apps, v in [enum2int(a.1), enum2int(a.2), a.3] ]);

constraint assert(sum(need) <= card(TA), "TA ไม่พอกับที่วิชาต้องการ");

array[TA] of var COURSE: assign;                 % ตัดสินใจ: TA t ไปวิชาไหน
array[TA] of var 1..3: score;

% แต่ละวิชาได้ TA ตามจำนวนที่ต้องการพอดี
constraint global_cardinality(assign, [c | c in COURSE], need);

% TA ไปได้เฉพาะวิชาที่สมัคร
constraint forall(t in TA)(
  table([enum2int(t), enum2int(assign[t]), score[t]], app_table)
);

var int: total;
constraint total = sum(score);
solve maximize total;

output [ "\(c): " ++ join(", ", [ show(t) | t in TA where fix(assign[t]) = c ]) ++ "\n"
       | c in COURSE ]
    ++ [ "total = \(total)\n" ];
