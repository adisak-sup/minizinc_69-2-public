% ============================================================
% Week 2 · ตัวอย่างที่ 4 (v3): ร้านเค้กที่สมจริงขึ้น
%
% เพิ่มจาก 03_cakes_generic.mzn
%   - ยอดสั่งจองล่วงหน้า: สินค้า p ต้องทำอย่างน้อย preorder[p] ชิ้น
%   - ตู้เย็นมีที่จำกัด: สินค้าที่ต้องแช่เย็น (chilled[p] = true) รวมกันไม่เกิน fridge_slots
%   - output เป็นตาราง พร้อมบอกว่าวัตถุดิบไหนใช้หมด
%
% รันด้วยไฟล์ข้อมูล 2 ไฟล์พร้อมกัน (ข้อมูลร้าน + ข้อมูลเพิ่มของวันนี้):
%   minizinc 04_cakes_v3.mzn branch_sriracha.dzn 04_today.dzn
% ============================================================

int: n_products;
int: n_ingredients;
set of int: PRODUCT    = 1..n_products;
set of int: INGREDIENT = 1..n_ingredients;

array[PRODUCT] of string: product_name;
array[INGREDIENT] of string: ingredient_name;
array[PRODUCT] of int: profit;
array[INGREDIENT] of int: stock;
array[PRODUCT, INGREDIENT] of int: use;

% ---------- ข้อมูลเพิ่ม (จาก 04_today.dzn) ----------
array[PRODUCT] of int: preorder;      % ยอดจองล่วงหน้า
array[PRODUCT] of bool: chilled;      % ต้องแช่ตู้เย็นไหม
int: fridge_slots;                    % ตู้เย็นใส่ได้กี่ชิ้น

constraint assert(forall(p in PRODUCT, i in INGREDIENT)(use[p,i] >= 0),
                  "use[p,i] ต้องไม่ติดลบ");
constraint assert(forall(p in PRODUCT)(preorder[p] >= 0), "preorder ต้องไม่ติดลบ");

% bound บนของแต่ละสินค้า: วัตถุดิบที่ใช้ทำได้น้อยที่สุด (comprehension + where)
array[PRODUCT] of int: upper =
  [ min([ stock[i] div use[p,i] | i in INGREDIENT where use[p,i] > 0 ]) | p in PRODUCT ];

array[PRODUCT] of var 0..max(upper): make;

constraint forall(p in PRODUCT)(make[p] <= upper[p]);
constraint forall(i in INGREDIENT)(
  sum(p in PRODUCT)(use[p,i] * make[p]) <= stock[i]
);
constraint forall(p in PRODUCT)(make[p] >= preorder[p]);
constraint sum(p in PRODUCT where chilled[p])(make[p]) <= fridge_slots;

var int: total_profit = sum(p in PRODUCT)(profit[p] * make[p]);
solve maximize total_profit;

output [ "product      make  preorder\n" ]
    ++ [ product_name[p] ++ concat([" " | j in 1..12 - string_length(product_name[p])])
       ++ show_int(5, make[p]) ++ show_int(10, preorder[p]) ++ "\n"
       | p in PRODUCT ]
    ++ [ "profit = \(total_profit) baht\n" ]
    ++ [ "ใช้หมด: " ++ join(", ", [ ingredient_name[i] | i in INGREDIENT
           where fix(sum(p in PRODUCT)(use[p,i] * make[p])) = stock[i] ]) ++ "\n" ];
