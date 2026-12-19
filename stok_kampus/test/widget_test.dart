import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stok_kampus/main.dart';

Future<void> openLogin(WidgetTester tester) async {
  await tester.pumpWidget(const StokKampusApp());
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

Future<void> login(
  WidgetTester tester, {
  required String username,
  required String password,
  required String role,
}) async {
  await tester.enterText(find.byType(TextFormField).at(0), username);
  await tester.enterText(find.byType(TextFormField).at(1), password);
  await tester.tap(find.byIcon(Icons.arrow_drop_down));
  await tester.pumpAndSettle();
  await tester.tap(find.text(role).last);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Masuk'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Splash tiga detik dan Register tanpa aksi', (tester) async {
    await tester.pumpWidget(const StokKampusApp());
    await tester.pump(const Duration(milliseconds: 2999));
    expect(find.text('Inventaris perlengkapan kampus'), findsOneWidget);
    expect(find.text('Login'), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Buka halaman Register'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();
    expect(find.text('Pendaftaran akun'), findsOneWidget);
    await tester.tap(find.text('Kembali ke Login'));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Admin dapat mengubah stok, lalu logout', (tester) async {
    await openLogin(tester);
    await login(tester, username: 'admin', password: 'admin123', role: 'Admin');
    expect(find.text('Halo, admin!'), findsOneWidget);
    expect(find.text('Status: Admin'), findsOneWidget);

    await tester.tap(find.text('Kelola Stok'));
    await tester.pumpAndSettle();
    expect(find.text('Pengelolaan stok'), findsOneWidget);
    await tester.tap(find.byTooltip('Tambah Proyektor'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Inventaris'));
    await tester.pumpAndSettle();
    final projector = find.ancestor(
      of: find.text('Proyektor'),
      matching: find.byType(ListTile),
    );
    expect(
      find.descendant(of: projector, matching: find.text('5 unit')),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Dashboard'), findsNothing);
  });

  testWidgets(
    'Kredensial harus cocok dengan status dan User tidak bisa mengelola stok',
    (tester) async {
      await openLogin(tester);
      await login(tester, username: 'user', password: 'user123', role: 'Admin');
      expect(
        find.text('Username atau password tidak cocok dengan status.'),
        findsOneWidget,
      );
      await login(tester, username: 'user', password: 'user123', role: 'User');
      expect(find.text('Status: User'), findsOneWidget);
      expect(find.text('Ringkasan inventaris'), findsOneWidget);
      await tester.tap(find.text('Inventaris'));
      await tester.pumpAndSettle();
      expect(find.text('Daftar barang'), findsOneWidget);
      await tester.tap(find.text('Kelola Stok'));
      await tester.pumpAndSettle();
      expect(
        find.text('Kelola Stok hanya dapat diakses Admin.'),
        findsOneWidget,
      );
      expect(find.text('Daftar barang'), findsOneWidget);
      expect(find.text('Pengelolaan stok'), findsNothing);
    },
  );
}
