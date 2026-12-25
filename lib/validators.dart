import 'config.dart';

/// P2: ชื่อหนังสือ ต้องมี และยาวอย่างน้อย minTitle หลังตัดช่องว่างหน้า/หลัง
/// คืนข้อความ error หรือ null ถ้าผ่าน
String? validateTitle(String? v) {
  final title = (v ?? '').trim();
  if (title.isEmpty) return 'กรุณาใส่ชื่อหนังสือ';
  if (title.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}

/// P2: จำนวนหน้า ต้องเป็นจำนวนเต็ม 1 ถึง maxPages
String? validatePages(String? v) {
  final text = (v ?? '').trim();
  if (text.isEmpty) return 'กรุณาใส่จำนวนหน้า';
  final pages = int.tryParse(text, radix: 10); // ไม่ใช่เลขฐานสิบ → null
  if (pages == null) return 'จำนวนหน้าต้องเป็นจำนวนเต็ม';
  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}
