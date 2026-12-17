import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_apps/data/coffe_data.dart';
import 'package:flutter_apps/pages/home_page.dart';

void main() {
  test('coffee photo paths use normalized names and the jpg extension', () {
    expect(coffeeDexList.first.imagePath, 'assets/coffee/aceh_gayo_king.jpg');
    expect(
      coffeeDexList.every(
        (coffee) => RegExp(
          r'^assets/coffee/[a-z0-9_]+\.jpg$',
        ).hasMatch(coffee.imagePath),
      ),
      isTrue,
    );
  });

  testWidgets('search and rarity filters narrow the coffee collection', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('10 kopi'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Aceh');
    await tester.pumpAndSettle();
    expect(find.text('1 kopi'), findsOneWidget);
    expect(find.text('Aceh Gayo King'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Rare'));
    await tester.pumpAndSettle();
    expect(find.text('4 kopi'), findsOneWidget);
  });

  testWidgets('favorites can be added and filtered', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Tambah ke favorit').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Tampilkan favorit'));
    await tester.pumpAndSettle();

    expect(find.text('1 favorit'), findsOneWidget);
    expect(find.text('Aceh Gayo King'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus dari favorit'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada kopi favorit'), findsOneWidget);
  });

  testWidgets('wide layout displays coffee cards and opens details', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Aceh Gayo King'));
    await tester.pumpAndSettle();
    expect(find.text('Cerita di balik kopi'), findsOneWidget);
  });
}
