import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/validators.dart';

Future<void> addBook(WidgetTester t, String title, String pages) async {
  await t.tap(find.byType(FloatingActionButton));
  await t.pumpAndSettle();
  await t.enterText(find.byType(TextFormField).at(0), title);
  await t.enterText(find.byType(TextFormField).at(1), pages);
  await t.tap(find.text('บันทึก'));
  await t.pumpAndSettle();
}

void main() {
  test('config', () {
    expect(minTitle, 4);
    expect(maxPages, 500);
  });

  test('validateTitle', () {
    for (final bad in [null, '', '    ', 'abc', '  abc  ']) {
      expect(validateTitle(bad), isNotNull, reason: '$bad');
    }
    for (final ok in ['abcd', '  abcd  ']) {
      expect(validateTitle(ok), isNull, reason: ok);
    }
  });

  test('validatePages', () {
    for (final bad in [null, '', ' ', 'x', '1.5', '0', '-1', '501', '0x10']) {
      expect(validatePages(bad), isNotNull, reason: '$bad');
    }
    for (final ok in ['1', '500', ' 20 ']) {
      expect(validatePages(ok), isNull, reason: ok);
    }
  });

  testWidgets('P1 empty state', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
  });

  testWidgets('P2 errors keep Add open', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, ' abc ', '501');
    expect(find.text('ชื่อต้องยาวอย่างน้อย 4 ตัวอักษร'), findsOneWidget);
    expect(find.text('จำนวนหน้าต้องอยู่ระหว่าง 1–500'), findsOneWidget);
    expect(find.text('บันทึก'), findsOneWidget);
  });

  testWidgets('P3-P6 whole flow on a narrow screen', (t) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, '  Clean Code  ', '120');
    await addBook(t, 'W' * 200, '500');
    await addBook(t, 'Flutter', '96');
    expect(t.takeException(), isNull);
    expect(find.byType(ListTile), findsNothing);
    expect(find.text('Clean Code'), findsOneWidget);
    expect(find.text('อ่านจบ 0/3 เล่ม'), findsOneWidget);

    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextFormField).at(0), 'not saved');
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/3 เล่ม'), findsOneWidget);

    await t.tap(find.text('Clean Code'));
    await t.pumpAndSettle();
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/3 เล่ม'), findsOneWidget);

    await t.tap(find.text('Clean Code'));
    await t.pumpAndSettle();
    expect(find.text('120 หน้า'), findsOneWidget);
    await t.tap(find.text('อ่านจบแล้ว'));
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 1/3 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(
      t.widget<Text>(find.text('Clean Code')).style!.decoration,
      TextDecoration.lineThrough,
    );
    expect(t.widget<Text>(find.text('Flutter')).style!.decoration, isNull);
  });
}
