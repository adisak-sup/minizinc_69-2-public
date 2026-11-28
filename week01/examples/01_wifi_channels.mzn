% ============================================================
% Week 1 · ตัวอย่างที่ 3: จัดช่องสัญญาณ Wi-Fi (Frequency Assignment)
% โดเมน: เครือข่ายคอมพิวเตอร์ — โมเดล "แบบเดียวกับระบายสีแผนที่"
%
% ชั้น 3 ของตึกมี access point (AP) 5 ตัว ช่อง 2.4 GHz มี 1..11
% AP ที่อยู่ใกล้กันจะรบกวนกัน ถ้าใช้ช่องที่ "ห่างกันน้อยกว่า 5"
% (ช่องที่ไม่ทับกันคือ 1, 6, 11)
%
%        lobby ---- cafe
%          |    \     |
%        office --- lab
%          |
%        meeting
%
% รัน:  minizinc 01_wifi_channels.mzn
% ============================================================

var 1..11: lobby;
var 1..11: cafe;
var 1..11: lab;
var 1..11: office;
var 1..11: meeting;

% AP ที่อยู่ติดกันต้องใช้ช่องห่างกันอย่างน้อย 5
constraint abs(lobby - cafe)    >= 5;
constraint abs(lobby - office)  >= 5;
constraint abs(lobby - lab)     >= 5;
constraint abs(cafe - lab)      >= 5;
constraint abs(office - lab)    >= 5;
constraint abs(office - meeting) >= 5;

% ห้องประชุมติดกับ AP ของบริษัทข้างๆ ที่ใช้ช่อง 6 อยู่แล้ว
constraint meeting != 6;

solve satisfy;

output ["lobby=\(lobby) cafe=\(cafe) lab=\(lab) ",
        "office=\(office) meeting=\(meeting)\n"];
