% ============================================================
% Week 2 · ตัวอย่างที่ 3: ร้านเค้กแบบทั่วไป (โมเดล + ไฟล์ข้อมูลแยกกัน)
%
% โมเดลนี้ไม่มีตัวเลขของร้านใดร้านหนึ่งเลย ข้อมูลทั้งหมดมาจาก .dzn
%
% รัน:  minizinc 03_cakes_generic.mzn branch_sriracha.dzn
%       minizinc 03_cakes_generic.mzn branch_bangsaen.dzn
%       minizinc 03_cakes_generic.mzn bad_data.dzn        (assert จะฟ้อง)
% ============================================================

% ---------- ข้อมูล (มาจาก .dzn) ----------
int: n_products;                          % จำนวนสินค้า
int: n_ingredients;                       % จำนวนวัตถุดิบ
set of int: PRODUCT    = 1..n_products;
set of int: INGREDIENT = 1..n_ingredients;

array[PRODUCT] of string: product_name;
array[INGREDIENT] of string: ingredient_name;
array[PRODUCT] of int: profit;                     % กำไรต่อชิ้น (บาท)
array[INGREDIENT] of int: stock;                   % วัตถุดิบที่มี
array[PRODUCT, INGREDIENT] of int: use;            % ใช้วัตถุดิบเท่าไรต่อชิ้น

% ---------- ตรวจข้อมูลก่อนแก้ปัญหา ----------
constraint assert(forall(p in PRODUCT, i in INGREDIENT)(use[p,i] >= 0),
                  "use[p,i] ต้องไม่ติดลบ");
constraint assert(forall(i in INGREDIENT)(stock[i] >= 0),
                  "stock[i] ต้องไม่ติดลบ");
constraint assert(forall(p in PRODUCT)(exists(i in INGREDIENT)(use[p,i] > 0)),
                  "สินค้าทุกชนิดต้องใช้วัตถุดิบอย่างน้อย 1 อย่าง (ไม่อย่างนั้นทำได้ไม่จำกัด)");

% ---------- ตัวแปรตัดสินใจ ----------
int: max_make = max(stock);                        % bound บนแบบหยาบๆ
array[PRODUCT] of var 0..max_make: make;           % ทำสินค้า p กี่ชิ้น

% ---------- ข้อจำกัด: วัตถุดิบแต่ละอย่างต้องพอ ----------
constraint forall(i in INGREDIENT)(
  sum(p in PRODUCT)(use[p,i] * make[p]) <= stock[i]
);

% ---------- เป้าหมาย ----------
var int: total_profit = sum(p in PRODUCT)(profit[p] * make[p]);
solve maximize total_profit;

output [ product_name[p] ++ ": \(make[p])\n" | p in PRODUCT where fix(make[p]) > 0 ]
    ++ [ "profit = \(total_profit) baht\n" ];
