% ============================================================
% สัปดาห์ 4 v0: จัด TA ลงรายวิชา วิชาละ 1 คน ด้วยสิ่งที่รู้แล้ว (!= ทีละคู่)
% รัน:  minizinc 01_ta_v0.mzn ta_matrix.dzn
% ============================================================
enum TA;
enum COURSE;
array[TA, COURSE] of 0..3: pref;     % ความอยากสอน, 0 = ไม่ได้สมัคร

array[COURSE] of var TA: ta;         % ตัดสินใจ: วิชา c ได้ TA คนไหน

% TA 1 คนดูแลได้วิชาเดียว: ทุกคู่วิชาต้องได้ TA คนละคน
constraint forall(c1, c2 in COURSE where c1 < c2)(
  ta[c1] != ta[c2]
);

% ต้องเป็นวิชาที่ TA คนนั้นสมัครไว้
constraint forall(c in COURSE)(pref[ta[c], c] >= 1);

% ความพึงพอใจรวมสูงสุด
var int: total;
constraint total = sum(c in COURSE)(pref[ta[c], c]);
solve maximize total;

output [ "\(c): \(ta[c]) (\(pref[fix(ta[c]), c]))\n" | c in COURSE ]
    ++ [ "total = \(total)\n" ];
