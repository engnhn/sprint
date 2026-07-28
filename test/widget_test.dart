import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sprint/app/sprint_app.dart';

void main() {
  testWidgets('Sprint opens on the Pomodoro timer', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1280, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SprintApp());
    await tester.pumpAndSettle();

    expect(find.text('Sprint'), findsWidgets);
    expect(find.text('Odak'), findsOneWidget);
    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('Başlat'), findsOneWidget);
    expect(find.text('Ayarlar'), findsOneWidget);
  });

  testWidgets('starting timer switches to focus view until pause or reset', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(1280, 820);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SprintApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Başlat'));
    await tester.pumpAndSettle();

    expect(find.text('Ayarlar'), findsNothing);
    expect(find.text('Bugün'), findsNothing);
    expect(find.text('Duraklat'), findsOneWidget);
    expect(find.text('Sıfırla'), findsOneWidget);
    expect(find.text('Geç'), findsOneWidget);

    await tester.tap(find.text('Duraklat'));
    await tester.pumpAndSettle();

    expect(find.text('Ayarlar'), findsOneWidget);
    expect(find.text('Bugün'), findsOneWidget);

    await tester.tap(find.text('Başlat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sıfırla'));
    await tester.pumpAndSettle();

    expect(find.text('Ayarlar'), findsOneWidget);
    expect(find.text('Bugün'), findsOneWidget);
  });
}
