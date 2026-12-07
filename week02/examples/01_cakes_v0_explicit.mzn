% ============================================================
% Week 2 · ตัวอย่างที่ 1 (v0): ร้านเค้ก 10 สินค้า 6 วัตถุดิบ เขียนแบบสัปดาห์ที่ 1
%
% ตัวแปร 10 ตัว ข้อจำกัด 6 บรรทัด สัมประสิทธิ์ 60 ตัว ... และพิมพ์ผิดได้ง่ายมาก
% ถ้าเพิ่มสินค้าอีก 1 ชนิด ต้องแก้: ประกาศตัวแปร + ข้อจำกัดทั้ง 6 บรรทัด + objective + output
%
% รัน:  minizinc 01_cakes_v0_explicit.mzn
% ============================================================

var 0..100: banana;     var 0..100: chocolate;  var 0..100: cheesecake;
var 0..100: brownie;    var 0..100: cookie;     var 0..100: muffin;
var 0..100: croissant;  var 0..100: egg_tart;   var 0..100: bread;
var 0..100: roll_cake;

% แป้ง (g)
constraint 250*banana + 200*chocolate + 100*cheesecake + 150*brownie + 200*cookie
         + 220*muffin + 300*croissant + 150*egg_tart + 400*bread + 120*roll_cake <= 5000;
% น้ำตาล (g)
constraint 75*banana + 150*chocolate + 120*cheesecake + 200*brownie + 100*cookie
         + 110*muffin + 30*croissant + 90*egg_tart + 20*bread + 100*roll_cake <= 2000;
% เนย (g)
constraint 100*banana + 150*chocolate + 80*cheesecake + 180*brownie + 120*cookie
         + 90*muffin + 250*croissant + 110*egg_tart + 30*bread + 60*roll_cake <= 3000;
% ไข่ (ฟอง)
constraint 2*banana + 3*chocolate + 3*cheesecake + 4*brownie + 1*cookie
         + 2*muffin + 1*croissant + 6*egg_tart + 1*bread + 5*roll_cake <= 50;
% นม (ml)
constraint 0*banana + 100*chocolate + 200*cheesecake + 0*brownie + 0*cookie
         + 150*muffin + 100*croissant + 150*egg_tart + 200*bread + 80*roll_cake <= 1500;
% โกโก้ (g)
constraint 0*banana + 75*chocolate + 0*cheesecake + 90*brownie + 30*cookie
         + 0*muffin + 0*croissant + 0*egg_tart + 0*bread + 20*roll_cake <= 400;

solve maximize 320*banana + 500*chocolate + 500*cheesecake + 420*brownie + 260*cookie
             + 310*muffin + 430*croissant + 360*egg_tart + 220*bread + 380*roll_cake;

output ["banana=\(banana) chocolate=\(chocolate) cheesecake=\(cheesecake) ",
        "brownie=\(brownie) cookie=\(cookie)\n",
        "muffin=\(muffin) croissant=\(croissant) egg_tart=\(egg_tart) ",
        "bread=\(bread) roll_cake=\(roll_cake)\n",
        "profit = \(_objective) baht\n"];   % _objective = ค่าของ objective ใน solve maximize
