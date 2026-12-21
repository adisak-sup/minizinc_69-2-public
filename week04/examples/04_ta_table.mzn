% ============================================================
% สัปดาห์ 4 v1: ข้อมูลมาเป็นรายการใบสมัคร (TA, วิชา, คะแนน) -> table
% รัน:  minizinc 04_ta_table.mzn ta_apps.dzn
% ============================================================
include "globals.mzn";

enum TA;
enum COURSE;
array[int] of tuple(TA, COURSE, 1..3): apps;     % ใบสมัคร 1 แถว = 1 tuple

% table รับเฉพาะตาราง int: แตก tuple ทีละแถว แล้วแปลงชื่อเป็นเลขด้วย enum2int
array[int, 1..3] of int: app_table =
  array2d(index_set(apps), 1..3,
          [ v | a in apps, v in [enum2int(a.1), enum2int(a.2), a.3] ]);

array[COURSE] of var TA: ta;                     % วิชา c ได้ TA คนไหน
array[COURSE] of var 1..3: score;                % ความอยากสอนของคู่ที่เลือก

constraint alldifferent(ta);

% (TA ที่เลือก, วิชา, คะแนน) ต้องตรงกับใบสมัครสักแถว
constraint forall(c in COURSE)(
  table([enum2int(ta[c]), enum2int(c), score[c]], app_table)
);

var int: total;
constraint total = sum(score);
solve maximize total;

output [ "\(c): \(ta[c]) (\(score[c]))\n" | c in COURSE ]
    ++ [ "total = \(total)\n" ];
