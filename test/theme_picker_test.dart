import 'dart:io';

import 'package:flash_cards/controllers/app_controller.dart';
import 'package:flash_cards/translations.dart';
import 'package:flash_cards/screens/settings_screen.dart';
import 'package:flash_cards/services/store.dart';
import 'package:flash_cards/widgets/animated_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

void main() {
  test('15 animated themes each have icon, names and accent', () {
    final animated = animatedThemeIds.where((id) => id != 'none').toList();
    expect(animated.length, 15);
    for (final id in animatedThemeIds) {
      expect(animatedThemeIcons[id], isNotNull, reason: id);
      expect(animatedThemeNames[id]?.$1, isNotEmpty, reason: id);
      expect(animatedThemeNames[id]?.$2, isNotEmpty, reason: id);
      expect(animatedThemeAccents[id], isNotNull, reason: id);
    }
  });

  testWidgets('theme picker grid: icons, check, tap persists', (tester) async {
    late AppController controller;
    late Store store;
    await tester.runAsync(() async {
      final tmp = await Directory.systemTemp.createTemp('flashcards_theme');
      Hive.init(tmp.path);
      store = await Store.open();
      controller = Get.put(AppController(store));
    });
    tester.view.physicalSize = const Size(900, 2600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: const SettingsScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const ValueKey('theme-mode-picker')), findsOneWidget);
    expect(find.byKey(const ValueKey('animated-theme-grid')), findsOneWidget);
    // Scroll the settings list until the last theme card is built.
    for (final id in ['letters', 'birds', 'flowers']) {
      expect(find.byKey(ValueKey('animated-theme-$id')), findsOneWidget);
      expect(find.byIcon(animatedThemeIcons[id]!), findsWidgets);
      expect(find.text(animatedThemeNames[id]!.$1), findsOneWidget);
      expect(find.text(animatedThemeNames[id]!.$2), findsOneWidget);
    }

    final birds = find.byKey(const ValueKey('animated-theme-birds'));
    await tester.tap(birds);
    await tester.pump(const Duration(milliseconds: 300));
    expect(controller.animatedTheme.value, 'birds');
    expect(
      find.byKey(
        const ValueKey('animated-theme-check-birds'),
        skipOffstage: false,
      ),
      findsOneWidget,
    );
    // Persisted in the store, not just in memory.
    expect(store.animatedTheme, 'birds');

    // Dispose the repeating preview animations. Hive is left open:
    // closing it can wait forever on the tap's pending box write in
    // the fake-async test zone; the temp dir is per-run.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    Get.reset();
  });

  testWidgets('animated background has readability scrim', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AnimatedThemeBackground(
          themeId: 'flowers',
          child: Scaffold(body: Text('Readable text')),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const ValueKey('animated-theme-scrim')), findsOneWidget);
    expect(find.text('Readable text'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
