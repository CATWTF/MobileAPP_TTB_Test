# MobileAPP_TTB_Test

โปรเจกต์นี้รวมงานทดสอบตามโจทย์ 5 ข้อ:
- Question 1: List duplicate
- Question 2: Web login
- Question 3: API user profile
- Question 4: Jenkins pipeline
- Question 5: Cipher

แนวทางปัจจุบันรองรับทั้งการทดสอบแบบ mock และแบบ real โดยใช้ตัวแปร `TEST_MODE`.

## Project Structure (Tree)

```text
MobileAPP_TTB_Test/
|-- env.config.yaml
|-- init.resource
|-- Jenkinsfile
|-- README.md
|-- data/
|   |-- api/
|   |   `-- users_test_data.yaml
|   |-- Mobile App/
|   |   `-- cipher_test_data.yaml
|   `-- Web/
|       `-- login_test_data.yaml
|-- src/
|   |-- resources/
|   |   |-- keywords/
|   |   |   |-- api.common.resource
|   |   |   |-- db.common.resource
|   |   |   |-- Step_Test_Cases.resource
|   |   |   |-- validation.resource
|   |   |   |-- question_1/
|   |   |   |   `-- list_duplicate_keywords.resource
|   |   |   |-- question_2/
|   |   |   |   `-- web_login_keywords.resource
|   |   |   |-- question_3/
|   |   |   |   `-- api_user_keywords.resource
|   |   |   |-- question_4/
|   |   |   |   `-- jenkins_keywords.resource
|   |   |   `-- question_5/
|   |   |       `-- cipher_keywords.resource
|   |   `-- variables/
|   |       |-- api/
|   |       |   `-- api_common.yaml
|   |       |-- db/
|   |       |   `-- db_common.yaml
|   |       `-- test_mode.yaml
|   `-- scripts/
|       |-- question_1/
|       |   `-- q1_duplicate_items.robot
|       |-- question_2/
|       |   `-- q2_login_web.robot
|       |-- question_3/
|       |   `-- q3_get_user_profile_api.robot
|       |-- question_4/
|       |   `-- q4_pipeline_notes.md
|       `-- question_5/
|           |-- q5_cipher.robot
|           `-- q5_simple_cipher.py
`-- Test Resure/
	|-- question_1_q1_duplicate_items/
	|-- question_2_q2_login_web/
	|-- question_3_q3_get_user_profile_api/
	|-- question_4_q4_pipeline_notes/
	|-- question_4_jenkins/
	|-- question_5_q5_cipher/
	`-- question_5_q5_simple_cipher/
```

## 1) เครื่องมือและ Dependency

- Python 3.10+
- Robot Framework
- robotframework-seleniumlibrary
- robotframework-requests
- pyyaml

ติดตั้ง:

```bash
pip install robotframework robotframework-seleniumlibrary robotframework-requests pyyaml
```

## 2) โครงสร้างโปรเจกต์ (พร้อมหน้าที่)

### Root

- `env.config.yaml`
	- ค่ากลาง environment (sit/uat) สำหรับ web/api/mobile
- `init.resource`
	- shared settings ของ Robot
	- import library, shared resources และ shared variables
- `Jenkinsfile`
	- pipeline สำหรับรันแต่ละข้อ (Q1-Q5) เป็น stage แยก
	- เก็บผลที่ `Test Resure/question_4_jenkins`
	- สร้าง summary ท้ายงาน
- `README.md`
	- เอกสารอธิบายโครงสร้าง/วิธีรัน/หน้าที่ของแต่ละไฟล์

### data

- `data/api/users_test_data.yaml`
	- test data สำหรับ API profile
	- มี `existing_user`, `missing_user`, `edge_missing_user`
- `data/Web/login_test_data.yaml`
	- test data สำหรับ login
	- มี `valid_user`, `invalid_password`, `invalid_username`, `invalid_both`
- `data/Mobile App/cipher_test_data.yaml`
	- test data สำหรับ cipher

### src/resources/keywords (Reusable Keywords)

- `src/resources/keywords/api.common.resource`
	- keyword สำหรับสร้าง API session และเรียก user profile endpoint
- `src/resources/keywords/db.common.resource`
	- placeholder keyword ฝั่ง DB (connect/disconnect/query)
- `src/resources/keywords/Step_Test_Cases.resource`
	- keyword ขั้นตอนเว็บพื้นฐาน (open/login/logout/close)
	- มี fallback browser และ skip เมื่อไม่มี driver
- `src/resources/keywords/validation.resource`
	- keyword สำหรับ assert โครงสร้าง/ข้อมูล response ของ API

- `src/resources/keywords/question_1/list_duplicate_keywords.resource`
	- business keyword สำหรับหา duplicate ระหว่าง 2 list
- `src/resources/keywords/question_2/web_login_keywords.resource`
	- wrapper keyword สำหรับ login flow
	- รองรับ `TEST_MODE`:
		- `mock`: ไม่เปิด browser จริง ใช้ state ใน suite variable
		- `real`: เรียก Selenium flow จาก `Step_Test_Cases.resource`
- `src/resources/keywords/question_3/api_user_keywords.resource`
	- wrapper keyword สำหรับดึง user profile
	- รองรับ `TEST_MODE`:
		- `mock`: คืนค่า status/json จากไฟล์ data
		- `real`: เรียก API จริงผ่าน `api.common.resource`
- `src/resources/keywords/question_4/jenkins_keywords.resource`
	- โฟลเดอร์สำรองสำหรับ keyword เฉพาะข้อ 4 (ถ้าขยายต่อ)
- `src/resources/keywords/question_5/cipher_keywords.resource`
	- keyword สำหรับ decrypt ตัวอักษรแบบเลื่อนย้อนกลับ

### src/resources/variables

- `src/resources/variables/api/api_common.yaml`
	- ค่า API base เช่น `API_BASE_URL`
- `src/resources/variables/db/db_common.yaml`
	- ค่า DB config ตัวอย่าง
- `src/resources/variables/test_mode.yaml`
	- ควบคุมโหมดการทดสอบ (`TEST_MODE: "mock"` หรือ `"real"`)

### src/scripts (Test Script แยกตามโจทย์)

- `src/scripts/question_1/q1_duplicate_items.robot`
	- test case ตรวจ duplicate list
- `src/scripts/question_2/q2_login_web.robot`
	- test case login หลายสถานการณ์
- `src/scripts/question_3/q3_get_user_profile_api.robot`
	- test case API profile ทั้ง success และ not found
- `src/scripts/question_4/q4_pipeline_notes.md`
	- note อธิบาย pipeline (ไม่ใช่ไฟล์รันเทส)
- `src/scripts/question_5/q5_cipher.robot`
	- test case Robot สำหรับ cipher
- `src/scripts/question_5/q5_simple_cipher.py`
	- Python script decrypt cipher แบบ standalone

### Test Output

- `Test Resure/`
	- โฟลเดอร์ผลการรัน test/report ที่สร้างจากการรันจริงและการจำลอง pipeline

## 3) คำอธิบาย Test Case ที่ทำ

### Q1: Duplicate Items

ไฟล์: `src/scripts/question_1/q1_duplicate_items.robot`

Test case:
- `Check Duplicate Items From List A And List B`
	- ส่ง list A/B เข้า keyword `Find Duplicate Items`
	- คาดหวังผล `[1, 2, 3, 5, 6]`
	- ตรวจด้วย `Should Be Equal`

### Q2: Web Login (รองรับ Mock/Real)

ไฟล์: `src/scripts/question_2/q2_login_web.robot`

Test cases:
- `Login Success`
	- user/pass ถูกต้อง
	- คาดหวังข้อความ success และ logout success
- `Login Failed Password Incorrect`
	- username ถูก password ผิด
	- คาดหวังข้อความ `Your password is invalid!`
- `Login Failed Username Not Found`
	- username ไม่ถูกต้อง
	- คาดหวังข้อความ `Your username is invalid!`
- `Login Failed Both Invalid`
	- username/password ไม่ถูกทั้งคู่
	- คาดหวังข้อความ `Your username is invalid!`

หมายเหตุ:
- ใน mock mode ไม่เปิด browser
- ใน real mode จะเรียก Selenium keywords จริง

### Q3: API User Profile (รองรับ Mock/Real)

ไฟล์: `src/scripts/question_3/q3_get_user_profile_api.robot`

Test cases:
- `Get User Profile Success`
	- เรียก user ที่มีอยู่
	- คาดหวัง status 200
	- validate field id/email/first_name/last_name/avatar
- `Get User Profile Not Found`
	- เรียก user ที่ไม่มี
	- คาดหวัง status 404 และ body ว่าง
- `Get User Profile Not Found Edge Zero`
	- edge case id = 0
	- คาดหวัง status 404 และ body ว่าง

หมายเหตุ:
- ใน real mode ถ้า API ตอบ 401/403 จะ skip test เพื่อกัน false fail จาก environment

### Q4: Jenkins Pipeline

ไฟล์หลัก:
- `Jenkinsfile`
- `src/scripts/question_4/q4_pipeline_notes.md`

ลักษณะการทำงาน:
- แยก stage รัน Q1, Q2, Q3, Q4, Q5
- เขียนสถานะรายข้อเป็นไฟล์ `.status`
- สร้าง summary ที่ `Test Resure/question_4_jenkins/summary.txt`
- archive artifacts จาก `Test Resure/question_4_jenkins/**`

### Q5: Cipher

ไฟล์:
- `src/scripts/question_5/q5_cipher.robot`
- `src/scripts/question_5/q5_simple_cipher.py`

Test/Script behavior:
- เข้ารหัส `VTAOG` ด้วย shift ย้อนกลับ `k=2`
- ผลที่คาดหวังและผลจริงคือ `TRYME`

## 4) วิธีรัน

### รันทีละข้อ

```bash
robot src/scripts/question_1/q1_duplicate_items.robot
robot src/scripts/question_2/q2_login_web.robot
robot src/scripts/question_3/q3_get_user_profile_api.robot
robot src/scripts/question_5/q5_cipher.robot
python src/scripts/question_5/q5_simple_cipher.py
```

### รันแบบรวมทั้งโฟลเดอร์ scripts

```bash
robot src/scripts
```

### รันแบบ Jenkins simulation ในเครื่อง (ข้อ 4)

- ผลจะถูกเก็บที่ `Test Resure/question_4_jenkins`
- summary อยู่ที่ `Test Resure/question_4_jenkins/summary.txt`

## 5) การสลับโหมด Mock/Real

แก้ไฟล์ `src/resources/variables/test_mode.yaml`:

```yaml
TEST_MODE: "mock"
```

หรือ

```yaml
TEST_MODE: "real"
```

คำแนะนำ:
- ใช้ `mock` สำหรับรันได้ทุกเครื่องแบบเสถียร
- ใช้ `real` เมื่อ environment ภายนอก (browser driver / API) พร้อมใช้งาน
