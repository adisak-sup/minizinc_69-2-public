% ============================================================
% Workshop 3A (ทำในห้อง + การบ้านสัปดาห์ที่ 3): นัดสัมภาษณ์ฝึกงาน
% ============================================================
% บริษัทนัดผู้สมัครฝึกงานมาสัมภาษณ์ในวันเดียว แบ่งเป็นหลายช่วง (session)
% แต่ละช่วงมีหลายคิว (slot) ผู้สมัครแต่ละคนสัมภาษณ์ 1 คิว
% โดยกรรมการชุดหนึ่ง (panel) นั่งสัมภาษณ์พร้อมกัน
%
% ข้อจำกัดบังคับ (hard):
%   (1) กรรมการ 1 คนนั่งสัมภาษณ์ได้ทีละคน → ผู้สมัครที่มีกรรมการร่วมกัน ห้ามอยู่คิวเดียวกัน
%   (2) ผู้สมัครบางคนเดินทางไกล มาถึงได้ตั้งแต่คิว earliest[c] เป็นต้นไป
% ความต้องการ (soft):
%   (3) กรรมการแต่ละคนไม่อยากสัมภาษณ์เกิน max_per_session คนในช่วงเดียวกัน
%       เกินไป 1 คน = penalty 1 → ให้ total_penalty ต่ำสุด
%
% โครงเดียวกับตารางสอบในคาบ: ผู้สมัคร = วิชา, กรรมการ = นิสิต, คิว = คาบสอบ, ช่วง = วัน
%
% รัน:  minizinc --solver chuffed ws03a_interview.mzn data/public/ws03a_data1.dzn
% autograder ตรวจด้วย Chuffed กับชุดข้อมูลเปิด 2 ชุด และชุดซ่อนอีก 3 ชุด
%
% กติกา autograder: ห้ามเปลี่ยนชื่อตัวแปร slot และ total_penalty และห้ามแก้ส่วน output
%                   ส่งชื่อไฟล์ ws03a_interview.mzn
% ============================================================

% ---------- ข้อมูล (ให้แล้ว) ----------
enum CANDIDATE;                                % ผู้สมัคร
enum INTERVIEWER;                              % กรรมการ
int: n_sessions;                               % จำนวนช่วง
int: slots_per_session;                        % ช่วงละกี่คิว
set of int: SESSION = 1..n_sessions;
set of int: SLOT    = 1..n_sessions * slots_per_session;

array[INTERVIEWER, CANDIDATE] of 0..1: panel;  % 1 = กรรมการ i สัมภาษณ์ผู้สมัคร c
array[CANDIDATE] of SLOT: earliest;            % คิวแรกที่ผู้สมัคร c มาถึงได้
int: max_per_session;

% ---------- ตัวแปรตัดสินใจ (ให้แล้ว) ----------
array[CANDIDATE] of var SLOT: slot;            % ผู้สมัคร c สัมภาษณ์คิวไหน
array[CANDIDATE] of var SESSION: session;      % คิวนั้นอยู่ช่วงไหน
constraint forall(c in CANDIDATE)(
  session[c] = (slot[c] - 1) div slots_per_session + 1
);

% ---------- [TODO 1] ผู้สมัครที่มีกรรมการร่วมกัน ห้ามอยู่คิวเดียวกัน ----------
% คำใบ้: เหมือนวิชาที่มีนิสิตลงร่วมกันในตารางสอบ
%   forall(c1, c2 in CANDIDATE where c1 < c2 /\ exists(i in INTERVIEWER)(...))(...)



% ---------- [TODO 2] ห้ามนัดก่อนผู้สมัครมาถึง ----------



% ---------- [TODO 3] penalty และเป้าหมาย ----------
% ขั้นที่ 1: load[i,s] = จำนวนผู้สมัครที่กรรมการ i สัมภาษณ์ในช่วง s   (ใช้ sum ... bool2int)
% ขั้นที่ 2: over[i,s] = ส่วนที่เกิน max_per_session                (ใช้ if-then-else-endif)
% ขั้นที่ 3: total_penalty = ผลรวมของ over ทั้งหมด แล้ว solve minimize
var int: total_penalty;                        % [ห้ามลบ] autograder อ่านค่านี้
% constraint total_penalty = ... ;

solve satisfy;                                 % [TODO 3] เปลี่ยนเป็น solve minimize total_penalty

% ---------- ห้ามแก้ส่วนนี้ ----------
output [ show(c) ++ ": slot \(slot[c]) (session \(session[c]))\n" | c in CANDIDATE ]
    ++ [ "slot = \(slot)\n", "total_penalty = \(total_penalty)\n" ];
