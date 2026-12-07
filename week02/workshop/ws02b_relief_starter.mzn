% ============================================================
% Workshop 2B (การบ้านสัปดาห์ที่ 2): ส่งน้ำดื่มช่วยผู้ประสบภัยน้ำท่วม
% ============================================================
% มีคลังน้ำดื่มหลายแห่ง และศูนย์พักพิงหลายแห่ง ต้องตัดสินใจว่าจะส่งน้ำ
% จากคลัง w ไปศูนย์ s กี่แพ็ก (ship[w,s]) ให้ค่าขนส่งรวมต่ำที่สุด
%
% ข้อจำกัด:
%   (1) คลังแต่ละแห่งส่งออกรวมกันได้ไม่เกิน supply[w]
%   (2) ศูนย์พักพิงแต่ละแห่งต้องได้รับรวม "เท่ากับ" demand[s] พอดี
%   (3) เส้นทาง w → s ขนได้ไม่เกิน route_cap[w,s] แพ็ก
%       (route_cap = 0 แปลว่าถนนปิด ส่งไม่ได้เลย)
% เป้าหมาย: ค่าขนส่งรวม total_cost = sum ของ cost[w,s] * ship[w,s] ต่ำสุด
%
% ** ใช้ solver HiGHS **  (autograder ตรวจด้วย HiGHS)
%   minizinc --solver highs ws02b_relief.mzn ws02b_data1.dzn
%   minizinc --solver highs ws02b_relief.mzn ws02b_data2.dzn
%   ลองรันด้วย --solver gecode กับ ws02b_data2.dzn แล้วจับเวลาเทียบกันดู
% autograder จะตรวจกับข้อมูลชุดเปิด 2 ชุด และชุดซ่อนอีก 3 ชุด
%
% ส่วนที่ [สาธิตในห้อง]  : อาจารย์ทำให้ดูแล้ว ไม่ต้องแก้
% ส่วนที่ [TODO]         : นิสิตทำเอง แล้วส่งไฟล์นี้เข้า autograder
%
% กติกา autograder: ห้ามเปลี่ยนชื่อตัวแปร ship และ total_cost
%                   ส่งชื่อไฟล์ ws02b_relief.mzn
% ============================================================

% ---------- [สาธิตในห้อง] ข้อมูล ----------
int: n_warehouses;
int: n_shelters;
set of int: WAREHOUSE = 1..n_warehouses;
set of int: SHELTER   = 1..n_shelters;

array[WAREHOUSE] of string: warehouse_name;
array[SHELTER]   of string: shelter_name;
array[WAREHOUSE] of int: supply;                 % คลังมีน้ำดื่มกี่แพ็ก
array[SHELTER]   of int: demand;                 % ศูนย์พักพิงต้องการกี่แพ็ก
array[WAREHOUSE, SHELTER] of int: cost;          % ค่าขนส่งต่อแพ็ก (บาท)
array[WAREHOUSE, SHELTER] of int: route_cap;     % เส้นทางนี้ขนได้ไม่เกินกี่แพ็ก (0 = ถนนปิด)

% ---------- [สาธิตในห้อง] ตรวจข้อมูล ----------
constraint assert(sum(supply) >= sum(demand),
                  "น้ำดื่มในคลังรวมกันไม่พอกับที่ศูนย์พักพิงต้องการ");
constraint assert(forall(w in WAREHOUSE, s in SHELTER)(route_cap[w,s] >= 0 /\ cost[w,s] >= 0),
                  "cost และ route_cap ต้องไม่ติดลบ");

% ---------- [สาธิตในห้อง] ตัวแปรตัดสินใจ ----------
array[WAREHOUSE, SHELTER] of var 0..max(demand): ship;   % ส่งจากคลัง w ไปศูนย์ s กี่แพ็ก

% ---------- [TODO 1] คลังแต่ละแห่งส่งออกได้ไม่เกินที่มี ----------



% ---------- [TODO 2] ศูนย์พักพิงแต่ละแห่งได้น้ำครบตามที่ต้องการพอดี ----------



% ---------- [TODO 3] แต่ละเส้นทางขนได้ไม่เกิน route_cap (ถนนปิดต้องเป็น 0) ----------



% ---------- [TODO 4] ค่าขนส่งรวม และเป้าหมาย ----------
var int: total_cost;                            % [ห้ามลบ] autograder อ่านค่านี้
% constraint total_cost = ... ;

solve satisfy;                                  % [TODO 4] เปลี่ยนเป็น solve minimize total_cost

% ---------- ห้ามแก้ส่วนนี้ ----------
output [ "ship (แถว = คลัง, คอลัมน์ = ศูนย์พักพิง)\n" ]
    ++ [ show_int(6, ship[w,s]) ++ if s = n_shelters then "\n" else "" endif
       | w in WAREHOUSE, s in SHELTER ]
    ++ [ "total_cost = \(total_cost)\n" ];
