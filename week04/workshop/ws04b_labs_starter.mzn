% ============================================================
% Workshop 4B (การบ้านสัปดาห์ที่ 4): จัดนิสิตเข้า section แล็บ
% ============================================================
% วิชามีแล็บหลาย section (คนละวัน/เวลา) นิสิตแต่ละคนแจ้งว่าว่าง section ไหนบ้าง
% และเรียงอันดับว่าอยากได้ section ไหน (1 = อยากได้ที่สุด)
% อาจารย์ต้องจัดนิสิตแต่ละคนเข้า 1 section
%
% ข้อจำกัดบังคับ (hard):
%   (1) นิสิตเข้าได้เฉพาะ section ที่แจ้งว่าว่าง และ rank[s] ต้องเท่ากับอันดับที่นิสิตแจ้งไว้
%   (2) section k ต้องมีนิสิตอย่างน้อย cap_lo[k] คน และไม่เกิน cap_hi[k] คน
% เป้าหมาย (ความยุติธรรม แบบ min-max):
%   (3) worst = อันดับที่แย่ที่สุดที่นิสิตคนใดคนหนึ่งได้ → ทำให้ worst ต่ำที่สุด
%       (ไม่ใช่ผลรวม: ยอมให้หลายคนได้อันดับ 2 ดีกว่าให้คนเดียวได้อันดับ 4)
%
% ใช้ความรู้จากคาบ: table (v1 จัด TA), global_cardinality (v2) และ min-max (ภาคผนวก v3)
%
% รัน:  minizinc ws04b_labs.mzn data/public/ws04b_data1.dzn
% autograder ตรวจด้วย Gecode กับชุดข้อมูลเปิด 2 ชุด และชุดซ่อนอีก 3 ชุด
%
% กติกา autograder: ห้ามเปลี่ยนชื่อตัวแปร sec, rank, worst และห้ามแก้ส่วน output
%                   ส่งชื่อไฟล์ ws04b_labs.mzn
% ============================================================
include "globals.mzn";

% ---------- ข้อมูล (ให้แล้ว) ----------
enum STUDENT;
enum SECTION;
array[SECTION] of int: cap_lo;                       % จำนวนนิสิตต่ำสุดของ section
array[SECTION] of int: cap_hi;                       % จำนวนนิสิตสูงสุดของ section
array[int] of tuple(STUDENT, SECTION, 1..4): prefs;  % 1 แถว = (นิสิต, section ที่ว่าง, อันดับ)

% ---------- ตัวแปรตัดสินใจ (ให้แล้ว) ----------
array[STUDENT] of var SECTION: sec;                  % นิสิต s เข้า section ไหน
array[STUDENT] of var 1..4: rank;                    % อันดับของ section ที่ได้

% ---------- [TODO 1] เข้าได้เฉพาะ section ที่ว่าง และ rank ตรงกับที่แจ้ง ----------
% คำใบ้: แปลง prefs เป็นตาราง int 3 คอลัมน์ก่อน เหมือน app_table ใน Workshop 4A
%        แล้วใช้ table กับนิสิตทีละคน



% ---------- [TODO 2] จำนวนนิสิตต่อ section อยู่ระหว่าง cap_lo กับ cap_hi ----------
% คำใบ้: global_cardinality มีแบบ 4 argument: (ตัวแปร, ค่าที่นับ, จำนวนต่ำสุด, จำนวนสูงสุด)
%        ค่าที่นับ = [k | k in SECTION]



% ---------- [TODO 3] ทำให้อันดับที่แย่ที่สุดดีที่สุด ----------
var int: worst;                                      % [ห้ามลบ] autograder อ่านค่านี้
% constraint worst = ... ;

solve satisfy;                                       % [TODO 3] เปลี่ยนเป็น solve minimize worst

% ---------- ห้ามแก้ส่วนนี้ ----------
output [ show(k) ++ ": " ++ join(", ", [ show(s) | s in STUDENT where fix(sec[s]) = k ]) ++ "\n"
       | k in SECTION ]
    ++ [ "sec = \(sec)\n", "rank = \(rank)\n", "worst = \(worst)\n" ];
