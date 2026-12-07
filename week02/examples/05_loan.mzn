% ============================================================
% Week 2 · ตัวอย่างที่ 5: ผ่อนบ้าน (ตัวแปร float)
%
% ยอดหนี้ต้นเดือนถัดไป = ยอดหนี้เดือนนี้ + ดอกเบี้ย - ค่างวด
%   balance[m] = balance[m-1] * (1 + r) - payment
% ผ่อนครบ n_months เดือนแล้วต้องเหลือหนี้ 0
%
% โมเดลเดียวถามได้หลายทิศทาง ขึ้นกับว่าไฟล์ข้อมูลกำหนดค่าตัวไหน:
%   minizinc --solver highs 05_loan.mzn 05_loan_find_payment.dzn     (รู้ยอดกู้ → หาค่างวด)
%   minizinc --solver highs 05_loan.mzn 05_loan_find_principal.dzn   (รู้ค่างวด → กู้ได้เท่าไร)
%   minizinc --solver gecode 05_loan.mzn 05_loan_find_payment.dzn    (ลองเทียบกับ Gecode)
%   minizinc --solver gecode 05_loan.mzn 05_loan_find_rate.dzn       (รู้ยอดกู้+ค่างวด → ดอกเบี้ยกี่ %)
%   minizinc --solver highs  05_loan.mzn 05_loan_find_rate.dzn       (HiGHS ทำไม่ได้: ไม่เป็นเชิงเส้น)
%
% ตัวไหนที่ .dzn ไม่ได้กำหนด จะกลายเป็นสิ่งที่ solver ต้องหา
% ============================================================

var 0.0..0.3: annual_rate;                % ดอกเบี้ยต่อปี เช่น 0.06 = 6%
int: years;
int: n_months = 12 * years;
var float: r = annual_rate / 12.0;        % ดอกเบี้ยต่อเดือน

var 0.0..100000000.0: principal;          % ยอดกู้ (บาท)
var 0.0..1000000.0: payment;              % ค่างวดต่อเดือน (บาท)
array[0..n_months] of var float: balance; % ยอดหนี้หลังผ่อนเดือนที่ m

constraint balance[0] = principal;
constraint forall(m in 1..n_months)(
  balance[m] = balance[m-1] * (1.0 + r) - payment
);
constraint balance[n_months] = 0.0;

solve satisfy;

output ["ดอกเบี้ย     = " ++ format(12, 4, annual_rate * 100.0) ++ " % ต่อปี\n",
        "ยอดกู้      = " ++ format(12, 2, principal) ++ " บาท\n",
        "ค่างวด      = " ++ format(12, 2, payment) ++ " บาท/เดือน × \(n_months) เดือน\n",
        "จ่ายรวม     = " ++ format(12, 2, payment * n_months) ++ " บาท\n",
        "ดอกเบี้ยรวม = " ++ format(12, 2, payment * n_months - principal) ++ " บาท\n"];
