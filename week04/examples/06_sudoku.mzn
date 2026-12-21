% ============================================================
% ภาคผนวก สัปดาห์ 4: Sudoku 9x9 ด้วย alldifferent 27 ชุด (แถว 9 + คอลัมน์ 9 + กล่อง 9)
% รัน:  minizinc 06_sudoku.mzn
% ============================================================
include "alldifferent.mzn";

set of int: N = 1..9;
array[N, N] of 0..9: given = [|       % 0 = ช่องว่าง
  5,3,0, 0,7,0, 0,0,0 |
  6,0,0, 1,9,5, 0,0,0 |
  0,9,8, 0,0,0, 0,6,0 |
  8,0,0, 0,6,0, 0,0,3 |
  4,0,0, 8,0,3, 0,0,1 |
  7,0,0, 0,2,0, 0,0,6 |
  0,6,0, 0,0,0, 2,8,0 |
  0,0,0, 4,1,9, 0,0,5 |
  0,0,0, 0,8,0, 0,7,9 |];

array[N, N] of var N: x;

constraint forall(r, c in N where given[r,c] > 0)(x[r,c] = given[r,c]);
constraint forall(r in N)(alldifferent([x[r,c] | c in N]));          % แถว
constraint forall(c in N)(alldifferent([x[r,c] | r in N]));          % คอลัมน์
constraint forall(br, bc in 0..2)(                                   % กล่อง 3x3
  alldifferent([x[3*br + i, 3*bc + j] | i, j in 1..3]));

solve satisfy;
output [ show(x[r,c]) ++ if c = 9 then "\n" elseif c mod 3 = 0 then " | " else " " endif
       | r, c in N ];
