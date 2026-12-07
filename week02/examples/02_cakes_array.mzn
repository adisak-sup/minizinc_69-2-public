% ============================================================
% Week 2 · ตัวอย่างที่ 2 (v1): โจทย์เดียวกับตัวอย่างที่ 1 แต่ใช้ array
%
% ข้อจำกัดทั้ง 6 บรรทัดเหลือ forall เดียว, objective เหลือ sum เดียว
% ข้อมูลยังฝังอยู่ในโมเดล (ตัวอย่างที่ 3 จะแยกออกไปเป็น .dzn)
%
% รัน:  minizinc 02_cakes_array.mzn
% ============================================================

set of int: PRODUCT    = 1..10;
set of int: INGREDIENT = 1..6;      % แป้ง น้ำตาล เนย ไข่ นม โกโก้

array[PRODUCT] of int: profit = [320, 500, 500, 420, 260, 310, 430, 360, 220, 380];
array[INGREDIENT] of int: stock = [5000, 2000, 3000, 50, 1500, 400];

array[PRODUCT, INGREDIENT] of int: use =
  [| 250,  75, 100, 2,   0,  0
   | 200, 150, 150, 3, 100, 75
   | 100, 120,  80, 3, 200,  0
   | 150, 200, 180, 4,   0, 90
   | 200, 100, 120, 1,   0, 30
   | 220, 110,  90, 2, 150,  0
   | 300,  30, 250, 1, 100,  0
   | 150,  90, 110, 6, 150,  0
   | 400,  20,  30, 1, 200,  0
   | 120, 100,  60, 5,  80, 20 |];

array[PRODUCT] of var 0..100: make;

constraint forall(i in INGREDIENT)(
  sum(p in PRODUCT)(use[p,i] * make[p]) <= stock[i]
);

solve maximize sum(p in PRODUCT)(profit[p] * make[p]);

output ["make = \(make)\n",
        "profit = \(sum(p in PRODUCT)(profit[p] * make[p]))\n"];
