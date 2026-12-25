import 'package:flutter/material.dart';

import '../models/book.dart';

/// หน้ารายละเอียด: รับหนังสือมาตอนสร้างหน้า · กดอ่านจบแล้ว → ส่ง true กลับ
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('${book.pages} หน้า'),
          const SizedBox(height: 24),
          FilledButton(
            // P5: ไม่แก้หนังสือเอง แค่บอก Home ว่าอ่านจบแล้ว
            onPressed: () => Navigator.pop(context, true),
            child: const Text('อ่านจบแล้ว'),
          ),
        ],
      ),
    );
  }
}
