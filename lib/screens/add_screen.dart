import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

/// หน้าเพิ่มหนังสือ: กรอกฟอร์ม → ส่งหนังสือใหม่กลับ Home
/// หน้านี้ไม่แก้ลิสต์เอง
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _pagesCtrl = TextEditingController();

  // P6: ปิดหน้าแล้วคืนหน่วยความจำของ controller ทั้ง 2 ตัว
  @override
  void dispose() {
    _titleCtrl.dispose();
    _pagesCtrl.dispose();
    super.dispose();
  }

  // P2 + P4: ผ่านทุกช่องเท่านั้น ถึงจะปิดหน้าและส่งหนังสือกลับ
  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final title = _titleCtrl.text.trim();
    final pages = int.parse(_pagesCtrl.text.trim());
    Navigator.pop(context, Book(title, pages));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
              textInputAction: TextInputAction.next,
              validator: validateTitle,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _pagesCtrl,
              decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
              keyboardType: TextInputType.number,
              validator: validatePages,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('บันทึก')),
          ],
        ),
      ),
    );
  }
}
