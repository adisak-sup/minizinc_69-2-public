% ============================================================
% สัปดาห์ 4 v0 + alldifferent: เปลี่ยน != ทีละคู่เป็น global constraint 1 บรรทัด
% รัน:  minizinc 03_ta_alldiff.mzn ta_matrix.dzn
% ============================================================
include "alldifferent.mzn";          % หรือ include "globals.mzn"; (ได้ทุกตัว)

enum TA;
enum COURSE;
array[TA, COURSE] of 0..3: pref;     % ความอยากสอน, 0 = ไม่ได้สมัคร

array[COURSE] of var TA: ta;

% TA 1 คนดูแลได้วิชาเดียว
constraint alldifferent(ta);

constraint forall(c in COURSE)(pref[ta[c], c] >= 1);

var int: total;
constraint total = sum(c in COURSE)(pref[ta[c], c]);
solve maximize total;

output [ "\(c): \(ta[c]) (\(pref[fix(ta[c]), c]))\n" | c in COURSE ]
    ++ [ "total = \(total)\n" ];
