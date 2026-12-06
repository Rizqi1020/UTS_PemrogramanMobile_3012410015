import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts_rizqi/main.dart';

void main() {
  testWidgets('Home screen displays banner and all three menu items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Warung\nMang Ujang'), findsOneWidget);
    expect(find.text('Order Now'), findsOneWidget);
    expect(find.text('Available Menu'), findsOneWidget);
    expect(find.text('See All'), findsOneWidget);

    expect(find.text('Bakso Urat'), findsOneWidget);
    expect(find.text('Soto Betawi'), findsOneWidget);
    expect(find.text('Es Kelapa Muda'), findsOneWidget);
    expect(find.text('Rp. 18000'), findsOneWidget);
    expect(find.text('Rp. 22000'), findsOneWidget);
    expect(find.text('Rp. 8000'), findsOneWidget);
  });

  testWidgets('Empty cart flow shows Screen 2 empty basket state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Order Now'));
    await tester.pumpAndSettle();

    expect(find.text('Pesanan'), findsOneWidget);
    expect(find.text('Keranjang masih kosong'), findsOneWidget);
    expect(
      find.text('Yuk, tambahkan makanan atau minuman favoritmu'),
      findsOneWidget,
    );
    expect(find.text('Total Biaya'), findsOneWidget);
    expect(find.text('Rp.0'), findsOneWidget);

    final payButton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Bayar Sekarang'),
    );
    expect(payButton.onPressed, isNull);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Warung\nMang Ujang'), findsOneWidget);
  });

  testWidgets('Full order and payment success flow works end to end', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    // Add all three menu items to cart
    final cartButtons = find.byIcon(Icons.shopping_cart_outlined);
    expect(cartButtons, findsNWidgets(3));

    await tester.tap(cartButtons.first);
    await tester.pump();
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined).first);
    await tester.pump();
    await tester.ensureVisible(find.byIcon(Icons.shopping_cart_outlined).first);
    await tester.pump();
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined).first);
    await tester.pump();

    expect(find.text('3 item • Rp. 48000'), findsOneWidget);

    await tester.tap(find.text('Lihat Pesanan'));
    await tester.pumpAndSettle();

    // Screen 3: Pesanan with items
    expect(find.text('Bakso Urat'), findsOneWidget);
    expect(find.text('Soto Betawi'), findsOneWidget);
    expect(find.text('Es Kelapa Muda'), findsOneWidget);
    expect(find.text('Rp. 48000'), findsOneWidget);

    // Increment Bakso Urat quantity (+18000 => 66000)
    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pump();
    expect(find.text('Rp. 66000'), findsOneWidget);

    // Decrement Bakso Urat back to 1
    await tester.tap(find.byIcon(Icons.remove_rounded).first);
    await tester.pump();
    expect(find.text('Rp. 48000'), findsOneWidget);

    // Tap Bayar Sekarang -> Screen 4: Pembayaran Berhasil
    await tester.tap(find.text('Bayar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Pembayaran'), findsOneWidget);
    expect(find.text('Berhasil'), findsOneWidget);
    expect(find.text('Total bayar : Rp 48000 (3 item)'), findsOneWidget);
    expect(find.text('Kembali'), findsOneWidget);
    expect(find.text('Lihat ringkasan order'), findsOneWidget);

    // Open order summary bottom sheet
    await tester.tap(find.text('Lihat ringkasan order'));
    await tester.pumpAndSettle();

    expect(find.text('Ringkasan Order'), findsOneWidget);
    expect(find.text('Bakso Urat (1x)'), findsOneWidget);
    expect(find.text('Total (3 item)'), findsOneWidget);

    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();

    // Return to Home screen with cleared cart
    await tester.tap(find.text('Kembali'));
    await tester.pumpAndSettle();

    expect(find.text('Warung\nMang Ujang'), findsOneWidget);
    expect(find.text('Lihat Pesanan'), findsNothing);
  });

  testWidgets('Search filters menu items and See All resets filter', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Kelapa');
    await tester.pump();

    expect(find.text('Es Kelapa Muda'), findsOneWidget);
    expect(find.text('Bakso Urat'), findsNothing);
    expect(find.text('Soto Betawi'), findsNothing);

    await tester.tap(find.text('See All'));
    await tester.pump();

    expect(find.text('Bakso Urat'), findsOneWidget);
    expect(find.text('Soto Betawi'), findsOneWidget);
    expect(find.text('Es Kelapa Muda'), findsOneWidget);
  });

  testWidgets('Removing all items in OrderScreen transitions to empty state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.shopping_cart_outlined).first);
    await tester.pump();
    await tester.tap(find.text('Lihat Pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Rp. 18000'), findsNWidgets(2));

    await tester.tap(find.byIcon(Icons.remove_rounded));
    await tester.pump();

    expect(find.text('Keranjang masih kosong'), findsOneWidget);
    expect(find.text('Rp.0'), findsOneWidget);
  });

  testWidgets('Screens render without overflow on compact phone screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Order Now'));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang masih kosong'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.shopping_cart_outlined).first);
    await tester.pump();
    await tester.tap(find.text('Lihat Pesanan'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bayar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Pembayaran'), findsOneWidget);
    expect(find.text('Berhasil'), findsOneWidget);
  });
}
