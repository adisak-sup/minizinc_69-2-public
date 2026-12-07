# การบ้านสัปดาห์ที่ 2 (Workshop 2A + 2B)

**กำหนดส่ง:** ก่อนเริ่มคาบสัปดาห์ที่ 3 · ส่งผ่าน autograder · ส่งซ้ำได้ นับครั้งที่ดีที่สุด

| งาน | ไฟล์เริ่มต้น | ข้อมูลทดสอบ | ชื่อไฟล์ที่ส่ง | solver | คะแนน |
|---|---|---|---|---|---|
| 2A โรงงานเฟอร์นิเจอร์วางแผนผลิต | `ws02a_furniture_starter.mzn` | `data/public/ws02a_data1.dzn`, `ws02a_data2.dzn` | `ws02a_furniture.mzn` | Gecode | 10 |
| 2B ส่งน้ำดื่มช่วยผู้ประสบภัยน้ำท่วม | `ws02b_relief_starter.mzn` | `data/public/ws02b_data1.dzn`, `ws02b_data2.dzn` | `ws02b_relief.mzn` | **HiGHS** | 10 |

## กติกา
1. ทำเฉพาะส่วน `[TODO]` ส่วน `[สาธิตในห้อง]` อาจารย์ทำให้ดูแล้ว
2. **ห้ามเปลี่ยนชื่อตัวแปร** (`make`, `total_profit`, `ship`, `total_cost`) และห้ามแก้ส่วน `output`
3. **ห้ามใส่ตัวเลขของชุดข้อมูลใดลงในโมเดล** โมเดลต้องอ่านทุกอย่างจากไฟล์ `.dzn`
   autograder ตรวจกับข้อมูลชุดเปิด 2 ชุด **และชุดซ่อนอีก 3 ชุด** ที่ขนาดต่างกัน
4. ตัวแปรที่ autograder อ่าน (`total_profit`, `total_cost`) ต้องประกาศแยกแล้วกำหนดค่าด้วย `constraint`
   ตามที่ starter เตรียมไว้ ถ้าเขียน `var int: total_cost = ...;` ในบรรทัดเดียว autograder จะมองไม่เห็นตัวแปรนี้
5. โมเดลที่ compile ไม่ผ่าน ได้ `UNSATISFIABLE` หรือหมดเวลา (10 วินาที) จะได้ 0 คะแนนในชุดข้อมูลนั้น

## ทดสอบเองก่อนส่ง
```bash
minizinc ws02a_furniture.mzn data/public/ws02a_data1.dzn
minizinc ws02a_furniture.mzn data/public/ws02a_data2.dzn
minizinc --solver highs ws02b_relief.mzn data/public/ws02b_data1.dzn
minizinc --solver highs ws02b_relief.mzn data/public/ws02b_data2.dzn
```
ลองสร้างชุดข้อมูลของตัวเองเพิ่ม (เช่น เปลี่ยนจำนวนสินค้า หรือปิดถนนบางเส้น) แล้วดูว่าโมเดลยังทำงานได้

## ส่งและดูผลตรวจ
autograder แสดง `PASS`/`FAIL` ของแต่ละข้อสำหรับชุดข้อมูลเปิด และแสดงเฉพาะคะแนนรวมสำหรับชุดซ่อน
คะแนนของงานแต่ละข้อคือค่าเฉลี่ยของทั้ง 5 ชุด

## เกณฑ์คะแนน (ต่อชุดข้อมูล)
**2A** · ทรัพยากรพอ = 3 · ผลิตครบยอดสั่งจอง = 2 · ของชิ้นใหญ่ไม่เกินที่ในโกดัง = 2 · `total_profit` คำนวณถูก = 1 · กำไรสูงสุด (optimal) = 2

**2B** · คลังส่งไม่เกินที่มี = 2 · ศูนย์พักพิงได้ครบพอดี = 3 · ไม่เกินความจุเส้นทาง = 2 · `total_cost` คำนวณถูก = 1 · ค่าขนส่งต่ำสุด (optimal) = 2
