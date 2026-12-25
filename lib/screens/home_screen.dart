import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// หน้าแรก: เก็บลิสต์หนังสือ และเปิดหน้าอื่นจากที่นี่
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // P6: ลิสต์มีที่เดียวคือตรงนี้
  final _books = <Book>[];

  // P4: เปิดหน้าเพิ่ม → รอหนังสือใหม่ · กด Back ได้ null
  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  }

  // P5: เปิดรายละเอียดของเล่มที่แตะ → รอ true · กด Back ได้ null
  Future<void> _openDetail(Book b) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: b)),
    );
    if (!mounted || done != true) return;
    setState(() => b.finished = true);
  }

  @override
  Widget build(BuildContext context) {
    // นับใหม่ทุกครั้งที่วาดจอ ตัวเลขเลยตรงกับลิสต์เสมอ
    final finished = _books.where((b) => b.finished).length;
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text('อ่านจบ $finished/${_books.length} เล่ม'),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView(
                    // เว้นล่างไว้ ปุ่ม + จะได้ไม่บังแถวสุดท้าย
                    padding: const EdgeInsets.only(bottom: 88),
                    children: [for (final b in _books) _bookRow(b)],
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }

  // P3: หนึ่งแถว = จำนวนหน้า · ชื่อ · ไอคอนสถานะ
  Widget _bookRow(Book b) {
    return InkWell(
      onTap: () => _openDetail(b),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${b.pages}')),
            const SizedBox(width: 12),
            // Expanded ให้ชื่อยาวขึ้นบรรทัดใหม่ ไม่ล้นจอ
            Expanded(
              child: Text(
                b.title,
                style: TextStyle(
                  decoration: b.finished ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(b.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }
}
