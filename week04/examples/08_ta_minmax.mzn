% ============================================================
% ภาคผนวก สัปดาห์ 4 v3: TA มีน้อยกว่าวิชา คนหนึ่งรับได้หลายวิชา
% กระจายภาระให้ยุติธรรม = ทำให้ภาระของคนที่หนักที่สุดน้อยที่สุด (min-max)
% รัน:  minizinc 08_ta_minmax.mzn
% ============================================================
include "globals.mzn";

enum TA     = {Ann, Bank, Cream, Dew, Earth};
enum COURSE = {Prog, DataStr, Digital, Micro, Network, OS, Database, AI};
array[COURSE] of int: hours = [6, 4, 3, 5, 3, 4, 4, 3];   % ชั่วโมงต่อสัปดาห์
array[TA, COURSE] of bool: can = [|                         % สอนวิชานี้ได้ไหม
  true,  true,  false, false, false, false, true,  true  |
  false, false, true,  true,  true,  false, false, false |
  true,  true,  false, false, false, true,  true,  false |
  false, false, true,  true,  true,  true,  false, false |
  true,  false, false, false, false, false, true,  true  |];

array[COURSE] of var TA: ta;
constraint forall(c in COURSE)(can[ta[c], c]);

% ภาระของ TA แต่ละคน = ผลรวมชั่วโมงของวิชาที่ได้
array[TA] of var 0..sum(hours): load;
constraint forall(t in TA)(load[t] = sum(c in COURSE)(hours[c] * bool2int(ta[c] = t)));

var int: max_load;
constraint max_load = max(load);
solve minimize max_load;

output [ "\(t): " ++ join(", ", [ show(c) | c in COURSE where fix(ta[c]) = t ])
         ++ "  (\(load[t]) h)\n" | t in TA ]
    ++ [ "max_load = \(max_load)\n" ];
