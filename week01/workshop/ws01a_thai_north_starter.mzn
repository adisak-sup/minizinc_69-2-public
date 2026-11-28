% ============================================================
% Workshop 1A (การบ้านสัปดาห์ที่ 1): ระบายสีแผนที่ภาคเหนือตอนบน
% ============================================================
% โจทย์: ระบายสีแผนที่ 9 จังหวัดภาคเหนือตอนบน โดยจังหวัดที่มีพรมแดน
%        ติดกันต้องได้สีต่างกัน และใช้ "จำนวนสีน้อยที่สุด"
%
% พรมแดนที่ติดกัน (เฉพาะ 9 จังหวัดนี้, 14 คู่):
%   เชียงใหม่   – เชียงราย, ลำปาง, ลำพูน, แม่ฮ่องสอน
%   เชียงราย    – ลำปาง, พะเยา
%   ลำปาง      – ลำพูน, พะเยา, แพร่
%   น่าน        – พะเยา, แพร่, อุตรดิตถ์
%   พะเยา      – แพร่
%   แพร่        – อุตรดิตถ์
%
% ส่วนที่ [สาธิตในห้อง]  : อาจารย์ทำให้ดูแล้ว ไม่ต้องแก้
% ส่วนที่ [TODO]         : นิสิตทำเอง แล้วส่งไฟล์นี้เข้า autograder
%
% กติกา autograder:
%   - ห้ามเปลี่ยนชื่อตัวแปร และห้ามแก้ส่วน output
%   - ส่งชื่อไฟล์ ws01a_thai_north.mzn
%   - ทดสอบเอง:  minizinc ws01a_thai_north.mzn
% ============================================================

% ---------- [สาธิตในห้อง] parameter และ decision variables ----------
int: nc = 4;                     % จำนวนสีสูงสุดที่มีให้ใช้

var 1..nc: chiang_mai;
var 1..nc: chiang_rai;
var 1..nc: lampang;
var 1..nc: lamphun;
var 1..nc: mae_hong_son;
var 1..nc: nan;
var 1..nc: phayao;
var 1..nc: phrae;
var 1..nc: uttaradit;

% ---------- [สาธิตในห้อง] พรมแดนของเชียงใหม่ ----------
constraint chiang_mai != chiang_rai;
constraint chiang_mai != lampang;
constraint chiang_mai != lamphun;
constraint chiang_mai != mae_hong_son;

% ---------- [TODO 1] พรมแดนที่เหลืออีก 10 คู่ ----------
% constraint ... ;


% ---------- [TODO 2] ใช้จำนวนสีน้อยที่สุด ----------
% ประกาศตัวแปร  colors  (ชนิด var 1..nc) แทน "สีที่มีหมายเลขสูงสุดที่ใช้"
% บังคับให้ทุกจังหวัดมีสี <= colors แล้วเปลี่ยน solve เป็น minimize colors
var 1..nc: colors;
% constraint ... ;

solve satisfy;                   % [TODO 2] เปลี่ยนเป็น solve minimize ...

% ---------- ห้ามแก้ส่วนนี้ ----------
output ["chiang_mai=\(chiang_mai) chiang_rai=\(chiang_rai) lampang=\(lampang)\n",
        "lamphun=\(lamphun) mae_hong_son=\(mae_hong_son) nan=\(nan)\n",
        "phayao=\(phayao) phrae=\(phrae) uttaradit=\(uttaradit)\n",
        "colors=\(colors)\n"];
