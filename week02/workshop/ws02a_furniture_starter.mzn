% ============================================================
% Workshop 2A (การบ้านสัปดาห์ที่ 2): โรงงานเฟอร์นิเจอร์วางแผนผลิตประจำสัปดาห์
% ============================================================
% โรงงานผลิตเฟอร์นิเจอร์หลายชนิด แต่ละชนิดใช้ทรัพยากร (ไม้, ชั่วโมงช่างไม้,
% ชั่วโมงทำสี, ชุดน็อต ฯลฯ) ไม่เท่ากัน และมีกำไรต่อชิ้นไม่เท่ากัน
%
% ข้อจำกัด:
%   (1) ทรัพยากรแต่ละอย่างที่ใช้รวมกัน ต้องไม่เกิน capacity
%   (2) สินค้าแต่ละชนิดต้องผลิตอย่างน้อย min_order ชิ้น (ลูกค้าสั่งจองไว้แล้ว)
%   (3) สินค้าชิ้นใหญ่ (is_large[p] = true) รวมกันต้องไม่เกิน store_space ชิ้น
%       เพราะโกดังมีที่จำกัด
% เป้าหมาย: กำไรรวม (total_profit) สูงสุด
%
% โมเดลนี้ต้องทำงานได้กับ "ทุก" ไฟล์ข้อมูล ห้ามใส่ตัวเลขของชุดข้อมูลใดลงในโมเดล
%   minizinc ws02a_furniture.mzn ws02a_data1.dzn
%   minizinc ws02a_furniture.mzn ws02a_data2.dzn
% autograder จะตรวจกับข้อมูลชุดเปิด 2 ชุด และชุดซ่อนอีก 3 ชุด
%
% ส่วนที่ [สาธิตในห้อง]  : อาจารย์ทำให้ดูแล้ว ไม่ต้องแก้
% ส่วนที่ [TODO]         : นิสิตทำเอง แล้วส่งไฟล์นี้เข้า autograder
%
% กติกา autograder: ห้ามเปลี่ยนชื่อตัวแปร make และ total_profit
%                   ส่งชื่อไฟล์ ws02a_furniture.mzn
% ============================================================

% ---------- [สาธิตในห้อง] ข้อมูล ----------
int: n_products;
int: n_resources;
set of int: PRODUCT  = 1..n_products;
set of int: RESOURCE = 1..n_resources;

array[PRODUCT]  of string: product_name;
array[RESOURCE] of string: resource_name;
array[PRODUCT]  of int: profit;                 % กำไรต่อชิ้น (บาท)
array[RESOURCE] of int: capacity;               % ทรัพยากรที่มีในสัปดาห์นี้
array[PRODUCT, RESOURCE] of int: use;           % ใช้ทรัพยากร r เท่าไรต่อ 1 ชิ้น
array[PRODUCT]  of int: min_order;              % ยอดสั่งจองที่ต้องทำให้ได้
array[PRODUCT]  of bool: is_large;              % เป็นเฟอร์นิเจอร์ชิ้นใหญ่ไหม
int: store_space;                               % โกดังเก็บของชิ้นใหญ่ได้กี่ชิ้น

% ---------- [สาธิตในห้อง] ตรวจข้อมูล ----------
constraint assert(forall(p in PRODUCT, r in RESOURCE)(use[p,r] >= 0),
                  "use ต้องไม่ติดลบ");
constraint assert(forall(p in PRODUCT)(exists(r in RESOURCE)(use[p,r] > 0)),
                  "สินค้าทุกชนิดต้องใช้ทรัพยากรอย่างน้อย 1 อย่าง");

% ---------- [สาธิตในห้อง] ตัวแปรตัดสินใจ ----------
array[PRODUCT] of int: upper =
  [ min([ capacity[r] div use[p,r] | r in RESOURCE where use[p,r] > 0 ]) | p in PRODUCT ];
array[PRODUCT] of var 0..max(upper): make;     % ผลิตสินค้า p กี่ชิ้น

% ---------- [TODO 1] ทรัพยากรแต่ละอย่างต้องพอ ----------



% ---------- [TODO 2] ต้องผลิตอย่างน้อยเท่ายอดสั่งจอง ----------



% ---------- [TODO 3] ของชิ้นใหญ่รวมกันต้องไม่เกินที่ในโกดัง ----------
% (ใช้ sum ... where ... แบบเดียวกับตู้เย็นในร้านเค้ก)



% ---------- [TODO 4] กำไรรวม และเป้าหมาย ----------
var int: total_profit;                         % [ห้ามลบ] autograder อ่านค่านี้
% constraint total_profit = ... ;

solve satisfy;                                 % [TODO 4] เปลี่ยนเป็น solve maximize total_profit

% ---------- ห้ามแก้ส่วนนี้ ----------
output [ product_name[p] ++ ": \(make[p])\n" | p in PRODUCT ]
    ++ [ "make = \(make)\n", "total_profit = \(total_profit)\n" ];
