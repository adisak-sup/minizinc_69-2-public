% ============================================================
% Week 3 · ทบทวน: ส่งเค้กจากครัวกลางไปสาขา ขยายเป็น 3 ครัว 5 สาขา
% โมเดลเหมือน week02/examples/06_transport.mzn ทุกบรรทัด เปลี่ยนแค่ข้อมูล
% ใช้ในหน้า "เลือก solver": Gecode ไม่จบใน 2 นาที แต่ HiGHS ไม่ถึงวินาที
%
% ครัวกลาง k อบได้ไม่เกิน supply[k] ชิ้นต่อวัน
% สาขา b ต้องการ demand[b] ชิ้นต่อวัน
% ส่งจาก k ไป b ชิ้นละ cost[k,b] บาท
% ตัดสินใจ: ship[k,b] = ส่งจากครัว k ไปสาขา b กี่ชิ้น  → ค่าขนส่งรวมต่ำสุด
%
% รัน:  minizinc --solver highs 00_transport_3x5.mzn
%       minizinc 00_transport_3x5.mzn        (Gecode: กด Ctrl+C เมื่อรอนานพอ)
% ============================================================

int: n_kitchens = 3;
int: n_branches = 5;
set of int: KITCHEN = 1..n_kitchens;
set of int: BRANCH  = 1..n_branches;

array[KITCHEN] of string: kitchen_name = ["chonburi", "chachoengsao", "rayong"];
array[BRANCH]  of string: branch_name  = ["sriracha", "bangsaen", "pattaya", "ban_chang", "sattahip"];

array[KITCHEN] of int: supply = [260, 200, 220];
array[BRANCH]  of int: demand = [110, 140, 90, 120, 150];
array[KITCHEN, BRANCH] of int: cost =
  [|  5, 8, 6, 9, 12
   |  7, 4, 9, 3, 10
   | 11, 9, 4, 8,  3 |];

constraint assert(sum(supply) >= sum(demand), "ครัวรวมกันอบไม่พอกับที่สาขาต้องการ");

array[KITCHEN, BRANCH] of var 0..max(demand): ship;

% ครัวแต่ละแห่งส่งได้ไม่เกินที่อบได้   (รวมตามแถว)
constraint forall(k in KITCHEN)( sum(b in BRANCH)(ship[k,b]) <= supply[k] );
% สาขาแต่ละแห่งได้ของครบ              (รวมตามคอลัมน์)
constraint forall(b in BRANCH)( sum(k in KITCHEN)(ship[k,b]) = demand[b] );

var int: total_cost = sum(k in KITCHEN, b in BRANCH)(cost[k,b] * ship[k,b]);
solve minimize total_cost;

output [ "ship (แถว = ครัว, คอลัมน์ = สาขา)\n" ]
    ++ [ show_int(5, ship[k,b]) ++ if b = n_branches then "\n" else "" endif
       | k in KITCHEN, b in BRANCH ]
    ++ [ "cost = \(total_cost) baht\n" ];
