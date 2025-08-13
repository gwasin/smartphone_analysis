# Smartphone Data Analysis – SQL & Python Version

# โหลด Database https://www.kaggle.com/datasets/chaudharisanika/smartphones-dataset
## 📌 Overview
โปรเจคนี้เป็นการวิเคราะห์ข้อมูลสมาร์ทโฟนจากชุดข้อมูล `Smartphones_cleaned_dataset.csv`  
โดยใช้ทั้ง **SQL** และ **Python (pandas)** เพื่อฝึกการเขียนคำสั่งจาก **พื้นฐาน → ขั้นสูง**  
โจทย์ทั้งหมด 20 ข้อ ถูกออกแบบให้ไล่ระดับความยาก เหมาะสำหรับผู้ที่ต้องการฝึกการวิเคราะห์ข้อมูลด้วยสองภาษา

---

## 📂 File Structure
- `smartphone_ver_sql.sql` – รวมคำสั่ง **SQL** 20 ข้อพร้อมคำอธิบายโจทย์
- `smartphone_ver_py.ipynb` – Notebook **Python (pandas)** 20 ข้อพร้อมโค้ดและผลลัพธ์
- `Smartphones_cleaned_dataset.csv` – Dataset สำหรับการวิเคราะห์

---

## 🗂 Dataset Description
ตาราง `smartphones_cleaned` (ใน SQL) หรือ DataFrame `df` (ใน Python) มีคอลัมน์ดังนี้:
- `brand_name` – ยี่ห้อสมาร์ทโฟน
- `model` – รุ่นสมาร์ทโฟน
- `price` – ราคาสมาร์ทโฟน (บาท)
- `rating` – คะแนนรีวิว
- `has_5g`, `has_nfc`, `has_ir_blaster` – การรองรับฟีเจอร์
- `processor_brand`, `num_cores`, `processor_speed` – ข้อมูล CPU
- `battery_capacity`, `fast_charging_available`, `fast_charging` – แบตเตอรี่และการชาร์จ
- `ram_capacity`, `internal_memory`, `extended_memory_available`, `extended_upto` – หน่วยความจำ
- `screen_size`, `refresh_rate`, `resolution_width`, `resolution_height` – หน้าจอ
- `num_rear_cameras`, `primary_camera_rear`, `num_front_cameras`, `primary_camera_front` – กล้อง
- `os` – ระบบปฏิบัติการ

---

## 🚀 How to Use

### 1️⃣ ใช้งาน SQL Script
1. เปิดโปรแกรมฐานข้อมูล (เช่น PostgreSQL, MySQL, SQLite)
2. สร้างตาราง `smartphones_cleaned` โดยรันคำสั่ง `CREATE TABLE` ในไฟล์ `smartphone_ver_sql.sql`
3. Import ข้อมูลจาก `Smartphones_cleaned_dataset.csv` เข้าไปในตาราง
4. รันคำสั่ง SQL ตามแต่ละโจทย์ (แบ่งเป็น 20 ข้อ)

ตัวอย่าง:
```sql
-- ข้อ 1: แสดง brand_name, model, price ของมือถือทั้งหมด
SELECT brand_name, model, price
FROM smartphones_cleaned;
