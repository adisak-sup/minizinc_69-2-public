% ============================================================
% Week 1 · ตัวอย่างที่ 1: ระบายสีแผนที่ออสเตรเลีย (Map Coloring)
% อ้างอิง: MiniZinc Tutorial 2.1.1 "Our First Example"
%
% โจทย์: ระบายสี 7 รัฐ/เขตปกครอง ด้วยสีไม่เกิน nc สี
%        โดยรัฐที่มีพรมแดนติดกันต้องได้สีต่างกัน
%
% รัน:  minizinc 02_aust.mzn
%       minizinc --all-solutions 02_aust.mzn     (ดูทุกคำตอบ)
%       แก้ nc = 2 แล้วรันใหม่                     (ลอง 2 สี → UNSATISFIABLE)
% ============================================================

% --- Parameter: ค่าที่เรากำหนด ---
int: nc = 3;                 % จำนวนสีที่มีให้ใช้

% --- Decision variables: ค่าที่ solver ต้องหา ---
var 1..nc: wa;               % Western Australia
var 1..nc: nt;               % Northern Territory
var 1..nc: sa;               % South Australia
var 1..nc: q;                % Queensland
var 1..nc: nsw;              % New South Wales
var 1..nc: v;                % Victoria
var 1..nc: t;                % Tasmania (เกาะ ไม่ติดใคร)

% --- Constraints: รัฐที่ติดกันต้องสีต่างกัน ---
constraint wa != nt;
constraint wa != sa;
constraint nt != sa;
constraint nt != q;
constraint sa != q;
constraint sa != nsw;
constraint sa != v;
constraint q != nsw;
constraint nsw != v;

% --- Solve: หาคำตอบใดก็ได้ที่ถูกทุก constraint ---
solve satisfy;

% --- Output ---
output ["wa=\(wa)\t nt=\(nt)\t sa=\(sa)\n",
        "q=\(q)\t nsw=\(nsw)\t v=\(v)\n",
        "tas=\(t)\n"];
