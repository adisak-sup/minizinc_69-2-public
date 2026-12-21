% ============================================================
% สัปดาห์ 4: n ตำแหน่ง แต่มี TA แค่ n-1 คน -> ไม่มีคำตอบแน่นอน (นกพิราบเข้ารัง)
% เทียบ != ทีละคู่ กับ alldifferent ว่า solver ต้องค้นหามากแค่ไหนกว่าจะรู้
% รัน:  minizinc --statistics -D "n=11; use_global=false" 02_pigeonhole.mzn
%       minizinc --statistics -D "n=11; use_global=true"  02_pigeonhole.mzn
% ============================================================
include "alldifferent.mzn";

int: n;                              % จำนวนตำแหน่ง
bool: use_global;
array[1..n] of var 1..n-1: x;        % ตำแหน่ง i ได้ TA คนไหน (มี n-1 คน)

constraint if use_global
           then alldifferent(x)
           else forall(i, j in 1..n where i < j)(x[i] != x[j])
           endif;

solve satisfy;
