# README — รายละเอียดการติดตั้งและการรัน Robot Framework

สรุปสั้น ๆ: ไฟล์ตัวอย่างทดสอบอยู่ในโฟลเดอร์ `Test` (เช่น `Test/tests/vaccine_test.robot`) รายการแพ็กเกจอยู่ใน `Test/requirements.txt`

ขั้นตอนติดตั้ง (Windows)
1. เปิด Command Prompt หรือ PowerShell
2. ไปที่โฟลเดอร์โปรเจกต์ Test:
   ```
   cd d:\test-Project\Test
   ```
3. สร้างและเปิดใช้งาน virtual environment (แนะนำ):
   ```
   python -m venv .venv
   .venv\Scripts\activate
   ```
4. ติดตั้ง dependencies:
   ```
   pip install -r requirements.txt
   ```

คำสั่งรันที่ต้องการ (ให้รันจากโฟลเดอร์ `d:\test-Project\Test`)

- รันเฉพาะกรณีทดสอบที่มี tag `add_vaccine_no_location` และให้ผลลัพธ์อยู่ในโฟลเดอร์รายงานของ vaccine:
  ```
  robot -d reports/reports_vaccine -i add_vaccine_no_location tests/vaccine_test.robot
  ```

- รันและกำหนดชื่อไฟล์ output.xml เป็น `output2.xml`:
  ```
  robot -d reports/reports_vaccine -o output2.xml -i add_vaccine_no_location tests/vaccine_test.robot
  ```

- รันทั้งชุดทดสอบของ `vaccine_test.robot` (ทุก test case) และเก็บผลลัพธ์ในโฟลเดอร์ `reports/reports_vaccine`:
  ```
  robot -d reports/reports_vaccine tests/vaccine_test.robot
  ```

- รวมผลลัพธ์ (merge) ของหลายไฟล์ `output*.xml` เป็นรายงานเดียว (rebot จะสร้าง `report.html` และ `log.html` ในโฟลเดอร์ที่ระบุ):
  ```
  rebot --merge -d reports/reports_vaccine reports/reports_vaccine/output*.xml
  ```

- รันชุดทดสอบของ Developer และเก็บผลลัพธ์ในโฟลเดอร์ `reports/reports_DevUser`:
  ```
  robot -d reports/reports_DevUser tests/Developer.robot
  ```

คำอธิบายตัวเลือกที่ใช้บ่อย
- `robot` : คำสั่งสั่งให้รัน Robot Framework
- `-d <dir>` : กำหนดโฟลเดอร์สำหรับไฟล์ผลลัพธ์ (output.xml, report.html, log.html)
- `-o <file>` : ตั้งชื่อไฟล์ output XML ที่จะสร้าง (ค่าเริ่มต้น `output.xml`)
- `-i <tag>` : รันเฉพาะ test cases ที่มี tag ที่ระบุ (include)
- `rebot --merge` : รวมหลาย output XML เป็นไฟล์สรุปเดียว (จะสร้าง report.html/log.html ใหม่จากค่าที่รวมแล้ว)

หมายเหตุสั้น ๆ
- ตรวจสอบให้แน่ใจว่าโฟลเดอร์ `reports/reports_vaccine` และ `reports/reports_DevUser` มีสิทธิ์เขียนไฟล์
- หากเทสใช้ Selenium ให้ติดตั้ง WebDriver และเปิด Browser ที่ต้องการให้ถูกต้อง (เช่น ChromeDriver สำหรับ Chrome)
- หากต้องการรันจาก root ของโปรเจกต์ ให้เพิ่ม path `Test\` ต่อหน้าคำสั่งไฟล์ทดสอบ เช่น:
  ```
  robot -d Test\reports\reports_vaccine Test\tests\vaccine_test.robot
  ```
