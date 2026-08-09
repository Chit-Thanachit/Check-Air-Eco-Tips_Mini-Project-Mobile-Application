# Check-Air & Eco-Tips 🌬️

**Mini Project**
**แอปพลิเคชันตรวจสอบคุณภาพอากาศและมลพิษในประเทศไทย ("Check-Air & Eco-Tips)**

Check-Air & Eco-Tips เป็นแอปพลิเคชันที่พัฒนาขึ้นเพื่อช่วยให้ผู้ใช้งานสามารถติดตามสถานการณ์คุณภาพอากาศ (AQI) ฝุ่นละอองขนาดเล็ก (PM2.5 และ PM10) 
และสภาพอากาศ (อุณหภูมิและความชื้น) ได้แบบ Real-time ครอบคลุมพื้นที่ทั้ง 77 จังหวัดทั่วประเทศไทย โดยดึงข้อมูลที่แม่นยำจากฐานข้อมูลภายนอก 
(RESTful API) พร้อมด้วย "Eco-Tips" หรือคำแนะนำในการปฏิบัติตัวเพื่อรักษาสุขภาพและลดการสร้างมลพิษใน ชีวิตประจำวันอย่างเหมาะสมกับสถานการณ์ 

---

## 📸 Screenshots
*(นำรูปภาพหน้าจอจากไฟล์ Mini-Project_665412071-5-2.pdf หน้า Login, หน้า Home และหน้า Detail มาลากวางที่นี่)*

<div align="center">
  <img src="[URL_รูปหน้า_Login](https://github.com/user-attachments/assets/41c17674-1ddb-4749-8bde-46270e9f6595)" width="250" />
  <img src="[URL_รูปหน้า_Home](https://github.com/user-attachments/assets/2b8ef503-75a5-401a-ba4b-7fe7231b0137)" width="250" />
  <img src="[URL_รูปหน้า_Detail](https://github.com/user-attachments/assets/c381684e-fcc2-415e-b71c-613a38f17ae8)" width="250" />
</div>

---

## ✨ Features (ฟีเจอร์หลัก)

* **Real-time Monitoring:** ตรวจสอบค่า AQI, PM2.5, PM10 และสภาพอากาศแบบเรียลไทม์ 
* **77 Provinces Coverage:** รองรับการดึงข้อมูลครอบคลุมทั้ง 77 จังหวัดในประเทศไทย
* **Dynamic Color Indicators:** ตัวเลข AQI และกรอบพื้นหลังเปลี่ยนสีอัตโนมัติตามระดับความรุนแรงของฝุ่น (มาตรฐาน US AQI)
* **Smart Eco-Tips:** ระบบแสดงคำแนะนำการปฏิบัติตัว (เช่น การสวมหน้ากากอนามัย, การงดกิจกรรมกลางแจ้ง) ซึ่งเปลี่ยนแปลงตามค่า AQI ปัจจุบัน
* **Auto-Refresh & Pull-to-Refresh:** มีระบบตั้งเวลาอัปเดตข้อมูลจาก API อัตโนมัติทุกๆ 1 ชั่วโมง และรองรับการดึงหน้าจอลงเพื่อรีเฟรชข้อมูลด้วยตัวเอง
* **Form Validation:** ระบบหน้า Login พร้อมการตรวจสอบความถูกต้องของข้อมูล (Validation) และซ่อนรหัสผ่านเพื่อความปลอดภัย

---

## 🛠️ Tech Stack & Libraries

* **Framework:** Flutter (Dart)
* **State Management:** `StatefulWidget` & `setState`
* **API Integration:** `http` package สำหรับเรียกใช้ RESTful APIs
* **Data Parsing:** `dart:convert` สำหรับจัดการข้อมูลรูปแบบ JSON
* **Asynchronous Programming:** `Future`, `async/await`, และ `Timer`

---

## 📡 API Reference

โปรเจคนี้ใช้ข้อมูลแบบ Open Source จาก **Open-Meteo**:
* [Open-Meteo Air Quality API](https://open-meteo.com/en/docs/air-quality-api) (สำหรับข้อมูล AQI, PM2.5, PM10, CO, NO2, SO2, O3)
* [Open-Meteo Weather API](https://open-meteo.com/en/docs) (สำหรับข้อมูลอุณหภูมิ, ความชื้น, ความเร็วลม)

---

## 👨‍💻 Developer

**Thanachit Kanya**
* Information Technology / Computer Science Student
* GitHub: [@Chit-Thanachit](https://github.com/Chit-Thanachit)
