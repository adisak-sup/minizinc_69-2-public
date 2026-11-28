% ============================================================
% Week 1 · ตัวอย่างที่ 4: จัดคาบสอบ (Exam Timetabling) ด้วยจำนวนคาบน้อยที่สุด
% โดเมน: การศึกษา — อีกครั้งหนึ่งที่เป็น "graph coloring" (สี = คาบสอบ)
%
% วิชาที่มีนิสิตลงเรียนร่วมกัน ห้ามสอบคาบเดียวกัน
%   algo–db, algo–os, algo–ai, db–se, os–net, os–ai, ai–se, net–se
%
% เป้าหมาย: ใช้จำนวนคาบสอบ (last) ให้น้อยที่สุด
% รัน:  minizinc 05_exam_slots.mzn
% ============================================================

int: max_slots = 6;          % คาบสอบที่ห้องสอบมีให้ใช้

var 1..max_slots: algo;
var 1..max_slots: db;
var 1..max_slots: os;
var 1..max_slots: ai;
var 1..max_slots: net;
var 1..max_slots: se;

constraint algo != db;
constraint algo != os;
constraint algo != ai;
constraint db != se;
constraint os != net;
constraint os != ai;
constraint ai != se;
constraint net != se;

% last = คาบสุดท้ายที่ใช้ → ทุกวิชาต้องสอบไม่เกิน last
var 1..max_slots: last;
constraint algo <= last /\ db <= last /\ os <= last;
constraint ai <= last /\ net <= last /\ se <= last;

solve minimize last;

output ["algo=\(algo) db=\(db) os=\(os) ai=\(ai) net=\(net) se=\(se)\n",
        "slots used = \(last)\n"];
