% ============================================================
% Week 2 · ตัวอย่างที่ 6: ส่งเค้กจากครัวกลางไปสาขา (ตัวแปร 2 มิติ)
%
% ครัวกลาง k อบได้ไม่เกิน supply[k] ชิ้นต่อวัน
% สาขา b ต้องการ demand[b] ชิ้นต่อวัน
% ส่งจาก k ไป b ชิ้นละ cost[k,b] บาท
% ตัดสินใจ: ship[k,b] = ส่งจากครัว k ไปสาขา b กี่ชิ้น  → ค่าขนส่งรวมต่ำสุด
%
% รัน:  minizinc 06_transport.mzn
% ============================================================

int: n_kitchens = 2;
int: n_branches = 4;
set of int: KITCHEN = 1..n_kitchens;
set of int: BRANCH  = 1..n_branches;

array[KITCHEN] of string: kitchen_name = ["chonburi", "rayong"];
array[BRANCH]  of string: branch_name  = ["sriracha", "bangsaen", "pattaya", "ban_chang"];

array[KITCHEN] of int: supply = [140, 80];
array[BRANCH]  of int: demand = [60, 50, 70, 30];
array[KITCHEN, BRANCH] of int: cost =
  [| 4, 2, 6, 9
   | 7, 8, 3, 2 |];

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
