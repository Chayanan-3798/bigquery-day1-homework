# BigQuery SQL Homework - Day 1

- **ชื่อ-นามสกุล:** ชญานันท์ แก้วระวัง
- **รหัสนักศึกษา:** 673040379-8

---

## สรุปผลการ Query แต่ละข้อ

### ข้อ 1: ชื่อผู้หญิงยอดนิยม 10 อันดับแรก (babynames)
* **SQL Query:** ดูได้ในไฟล์ `queries.sql`
* **คำอธิบาย:** ดึงข้อมูลชื่อที่มี `gender = 'F'` เรียงลำดับจาก `count` มากไปน้อย 10 อันดับแรก
* **ผลลัพธ์ / Screenshot:**
  *(นำรูป Screenshot ผลลัพธ์จาก BigQuery Console มาวางที่นี่)*

---

### ข้อ 2: จำนวนชื่อและยอดรวมตามเพศ (babynames)
* **SQL Query:** ดูได้ในไฟล์ `queries.sql`
* **คำอธิบาย:** ใช้ `GROUP BY gender` เพื่อหาจำนวนชื่อที่ไม่ซ้ำกัน (`COUNT(DISTINCT name)`) และผลรวมของเด็กทั้งหมด (`SUM(count)`)
* **ผลลัพธ์ / Screenshot:**
  *(นำรูป Screenshot ผลลัพธ์จาก BigQuery Console มาวางที่นี่)*

---

### ข้อ 3: หาชื่อที่เป็น Unisex (babynames)
* **SQL Query:** ดูได้ในไฟล์ `queries.sql`
* **คำอธิบาย:** ใช้ `GROUP BY name` ร่วมกับ `HAVING COUNT(DISTINCT gender) = 2` เพื่อคัดกรองเฉพาะชื่อที่มีทั้งเพศ M และ F
* **ผลลัพธ์ / Screenshot:**
  *(นำรูป Screenshot ผลลัพธ์จาก BigQuery Console มาวางที่นี่)*

---

### ข้อ 4: น้ำหนักแรกเกิดเฉลี่ยแยกตามปี (natality)
* **SQL Query:** ดูได้ในไฟล์ `queries.sql` และ `analyze.py`
* **คำอธิบาย:** คำนวณค่าเฉลี่ย `AVG(weight_pounds)` โดยจัดกลุ่มตามปี `year` จาก Public Dataset
* **ผลลัพธ์ / Screenshot:**
  *(นำรูป Screenshot ผลลัพธ์จาก BigQuery Console มาวางที่นี่)*

---

### ข้อ 5: 10 รัฐที่มีจำนวนบันทึกมากที่สุด (natality)
* **SQL Query:** ดูได้ในไฟล์ `queries.sql`
* **คำอธิบาย:** กรองข้อมูลที่ `state IS NOT NULL` จากนั้นนับจำนวนแถวด้วย `COUNT(*)` แล้วจัดอันดับ 10 อันดับแรก
* **ผลลัพธ์ / Screenshot:**
  *(นำรูป Screenshot ผลลัพธ์จาก BigQuery Console มาวางที่นี่)*

---

## ส่วนที่ใช้ AI ช่วยเหลือ (AI Usage Transparency)
* ใช้ AI ช่วยตรวจสอบ Syntax ความถูกต้องของ SQL Clause เช่น การใช้ `HAVING` ร่วมกับ `COUNT(DISTINCT)` ในโจทย์ข้อ 3 (Unisex)
* ใช้ AI ช่วยเขียน Boilerplate โค้ด Python สำหรับ BigQuery Client ในไฟล์ `analyze.py`
