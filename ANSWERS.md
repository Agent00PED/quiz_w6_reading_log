# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: วงศธร อยู่แก้ว
รหัสนักศึกษา: 67111427
ค่าของฉัน (จาก lib/config.dart): minTitle = 4 · maxPages = 500

## A1 · validation (Q1)
- (`lib/validators.dart:5-10`):

```dart
String? validateTitle(String? v) {
  final title = (v ?? '').trim();
  if (title.isEmpty) return 'กรุณาใส่ชื่อหนังสือ';
  if (title.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}
```

- ตัดช่องว่างก่อน → ถ้าว่างหรือสั้นกว่า 4 ตัว คืนข้อความ error → ถ้าผ่านคืน `null`
- ไม่ผ่าน (ยาว 3): `"Git"` ขึ้นว่า "ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร" → screenshots/s2_error.png
- ผ่านพอดี (ยาว 4 มีช่องว่างหน้า/หลัง): `"  Dart  "` → screenshots/s3_list.png
- ช่องว่างไม่ทำให้ผลผิด เพราะบรรทัด 6 ตัดช่องว่างหน้า/หลังทิ้ง ก่อนนับความยาวที่บรรทัด 8

## A2 · setState (Q1)
- เรียก setState ที่ `lib/screens/home_screen.dart:37`
- ลบ setState แล้วกด "อ่านจบแล้ว": จอเหมือนเดิม ยังเป็น 0/1 ไม่ขีดฆ่า ไอคอนไม่เปลี่ยน
- เพราะค่าใน `b` เปลี่ยนแล้ว แต่ไม่มี `setState` บอก Flutter `build()` เลยไม่ทำงาน จอจึงเป็นของเก่า
- พอเพิ่มเล่มที่ 2 (มี `setState`) จอวาดใหม่ ถึงขึ้น 1/2
- ใส่ setState กลับคืนแล้ว

## A3 · รับผลลัพธ์จาก Add (Q2)
- (`lib/screens/home_screen.dart:22-27`):

```dart
final book = await Navigator.push<Book>(
  context,
  MaterialPageRoute(builder: (_) => const AddScreen()),
);
if (!mounted || book == null) return;
setState(() => _books.add(book));
```

- เปิดหน้าเพิ่มหนังสือแล้วรอผล → ถ้าได้หนังสือกลับมา ก็เพิ่มลง list แล้ววาดจอใหม่
- กด Back ได้ `null` → บรรทัด 26 หยุดตรงนั้น ไม่เพิ่มหนังสือ
- ตรวจ `mounted` เพราะระหว่างรอ หน้า Home อาจถูกปิดไปแล้ว ถ้าเรียก `setState` จะ error

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งหนังสือที่แตะผ่าน constructor: `DetailScreen(book: b)` (`lib/screens/home_screen.dart:34`)
- Detail ส่ง `true` กลับ (`lib/screens/detail_screen.dart:24`)
- list อยู่ใน State ของ Home (`lib/screens/home_screen.dart:18`) เพราะ Home เป็นหน้าที่แสดง list และเปิดอยู่ตลอด ถ้าเก็บใน AddScreen ปิดหน้าแล้ว list จะหาย
- dispose controller ที่ `lib/screens/add_screen.dart:23-24`

## การใช้ AI และแหล่งข้อมูล
- ใช้ Claude Code เขียนโค้ด แก้โค้ด ทดสอบ แคปหน้าจอ และร่างคำตอบ
- ตรวจหรือแก้เอง: แก้ไขและปรับคำตอบ รวมถึงทดสอบโปรแกรม
