% ============================================================
% Week 3 · ภาคผนวก: วาง queen n ตัวบนกระดาน n x n ไม่ให้กินกัน
% ใช้เทียบกับส่งเค้ก 3 x 5: โจทย์ "ห้ามซ้ำ" แบบนี้ CP ถนัด แต่ MIP ไม่ถนัด
%
% ตัดสินใจ: q[i] = queen ในคอลัมน์ i อยู่แถวไหน (คอลัมน์ละ 1 ตัวอยู่แล้ว)
% ห้ามอยู่แถวเดียวกัน และห้ามอยู่แนวทแยงเดียวกัน
%
% รัน:  minizinc -D "n=200" 06_queens.mzn                     (Gecode < 1 วินาที)
%       minizinc -D "n=1000" 06_queens.mzn                    (Gecode ~3 วินาที)
%       minizinc --solver highs -D "n=200" 06_queens.mzn      (HiGHS: กด Ctrl+C เมื่อรอนานพอ)
% ============================================================
include "alldifferent.mzn";

int: n;
array[1..n] of var 1..n: q;

constraint alldifferent(q);                              % ห้ามแถวซ้ำ
constraint alldifferent([q[i] + i | i in 1..n]);         % ห้ามทแยง /
constraint alldifferent([q[i] - i | i in 1..n]);         % ห้ามทแยง \

solve satisfy;

output ["n = \(n), first 10 columns: \([q[i] | i in 1..min(n, 10)])\n"];
