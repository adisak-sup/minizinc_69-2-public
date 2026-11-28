% ============================================================
% Week 1 · (ตัวอย่างล่วงหน้า — arrays จะเรียนสัปดาห์ที่ 2)
% Graph coloring แบบทั่วไป: รับกราฟจากไฟล์ .dzn
% ใช้คู่กับ 03_bruteforce_vs_cp.py
% ============================================================

int: n;                                  % จำนวนโหนด
int: k;                                  % จำนวนสี
int: m;                                  % จำนวนเส้นเชื่อม
array[1..m, 1..2] of int: edges;         % คู่โหนดที่ติดกัน

array[1..n] of var 1..k: color;

constraint forall(e in 1..m)(color[edges[e,1]] != color[edges[e,2]]);

solve satisfy;

output ["color = \(color)\n"];
