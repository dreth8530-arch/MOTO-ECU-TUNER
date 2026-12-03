MOTO ECU TUNER - iOS starter project
===================================

โปรเจกต์เริ่มต้นสำหรับ Honda Wave 125i LED 2023

สิ่งที่มีในรุ่นนี้:
- SwiftUI native iOS app
- Dashboard
- เปิดไฟล์ BIN ผ่าน iOS Files
- แสดงข้อมูล Hex แบบอ่านอย่างเดียว
- Export สำเนา BIN
- หน้า Fuel Map / Ignition Map แบบล็อกไว้จนกว่าจะยืนยันโครงสร้างข้อมูล

สิ่งที่ยังไม่มี:
- การเชื่อมต่อ USB กับ ECU
- การอ่านค่าจาก ECU จริง
- การถอดรหัส Fuel / Ignition map
- การแก้ไบต์ BIN, checksum correction หรือการแฟลช ECU

เริ่มต้นบน Windows 11:
1. แตก ZIP
2. สร้าง GitHub repository ชื่อ MOTO-ECU-TUNER (Private แนะนำ)
3. อัปโหลดไฟล์ทั้งหมดใน ZIP ไปยัง repository
4. สมัคร/เข้าสู่ Codemagic แล้วเชื่อม GitHub repository
5. เลือก workflow จาก codemagic.yaml แล้วเริ่ม build

หมายเหตุ:
- Codemagic workflow ปัจจุบันเป็น unsigned build เพื่อทดสอบว่าคอมไพล์ผ่านก่อน
- การติดตั้งบน iPhone ต้องมีการเซ็นแอปและ provisioning ที่ถูกต้อง
- บัญชี Apple ฟรีสามารถใช้ทดสอบแอปบนอุปกรณ์ส่วนตัวผ่าน Xcode ได้เมื่อมี Mac; ข้อจำกัดและการต่ออายุ provisioning เป็นไปตาม Apple
- การแจกจ่าย TestFlight/App Store ต้องใช้ Apple Developer Program แบบชำระเงิน
- ห้ามใช้ไฟล์ที่ยังไม่ยืนยัน map definition/checksum ไปเขียน ECU จริง
