import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'controllers/app_controller.dart';
import 'screens/cards_screen.dart';
import 'screens/degree_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/verb_forms_screen.dart';
import 'services/store.dart';
import 'widgets/animated_theme.dart';
import 'widgets/common.dart';
import 'translations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final store = await Store.open();
  final controller = Get.put(AppController(store));
  runApp(FlashCardsApp(controller: controller));
}

class FlashCardsApp extends StatelessWidget {
  final AppController controller;
  const FlashCardsApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF2563EB);
    return GetMaterialApp(
      title: 'Flash Cards',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: Locale(controller.language.value),
      fallbackLocale: const Locale('bn'),
      theme: _theme(seed, Brightness.light),
      darkTheme: _theme(seed, Brightness.dark),
      themeMode: controller.themeMode,
      builder: (context, child) => Obx(
        () => AnimatedThemeBackground(
          themeId: controller.animatedTheme.value,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: const ShellScreen(),
    );
  }
}

/// Theme with solid, readable surfaces (cards, app bar, bottom nav)
/// over the animated background, so text contrast never depends on
/// the animation behind it.
ThemeData _theme(Color seed, Brightness brightness) {
  final dark = brightness == Brightness.dark;
  // Bright, pleasant palette: fresh white/blue in light mode,
  // deep navy/slate with colourful accents in dark mode. No
  // dark-green/black dominance.
  final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: brightness)
      .copyWith(
        primary: dark ? const Color(0xFF7FB2FF) : const Color(0xFF2563EB),
        secondary: dark ? const Color(0xFFF9A8D4) : const Color(0xFFDB2777),
        tertiary: dark ? const Color(0xFFFCD34D) : const Color(0xFFD97706),
        surface: dark ? const Color(0xFF0F1B2D) : const Color(0xFFF7FAFF),
        onSurface: dark ? const Color(0xFFE8EEF7) : const Color(0xFF17233B),
        surfaceContainerLowest: dark
            ? const Color(0xFF0B1524)
            : const Color(0xFFFFFFFF),
        surfaceContainerLow: dark
            ? const Color(0xFF16263F)
            : const Color(0xFFFFFFFF),
        surfaceContainer: dark
            ? const Color(0xFF1B2E4A)
            : const Color(0xFFEFF6FF),
        surfaceContainerHigh: dark
            ? const Color(0xFF22385A)
            : const Color(0xFFDBEAFE),
        surfaceContainerHighest: dark
            ? const Color(0xFF2A4266)
            : const Color(0xFFBFDBFE),
        primaryContainer: dark
            ? const Color(0xFF1E3A5F)
            : const Color(0xFFDBEAFE),
        onPrimaryContainer: dark
            ? const Color(0xFFDBEAFE)
            : const Color(0xFF1E3A8A),
        secondaryContainer: dark
            ? const Color(0xFF4A2545)
            : const Color(0xFFFCE7F3),
        tertiaryContainer: dark
            ? const Color(0xFF4A3A14)
            : const Color(0xFFFEF3C7),
      );
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.transparent,
    colorScheme: scheme,
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerLow.withValues(alpha: 0.94),
      elevation: 1,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface.withValues(alpha: 0.92),
      foregroundColor: scheme.onSurface,
      surfaceTintColor: Colors.transparent,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surface.withValues(alpha: 0.94),
      surfaceTintColor: Colors.transparent,
    ),
    listTileTheme: ListTileThemeData(
      textColor: scheme.onSurface,
      iconColor: scheme.onSurfaceVariant,
    ),
  );
}

class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    final pages = [
      const HomeScreen(),
      const CardsScreen(),
      const FavoritesScreen(),
      const ProgressScreen(),
      const ProfileScreen(),
    ];
    final titles = ['home', 'cards', 'favorites', 'progress', 'profile'];
    return Obx(
      () => Scaffold(
        appBar: AppAppBar(
          title: c.tabIndex.value == 0
              ? 'Flashcard'
              : titles[c.tabIndex.value].tr,
          titleLeft: c.tabIndex.value == 0,
          onSettings: () => Get.to(() => const SettingsScreen()),
          actions: [
            // Adjective context on the Cards tab: shuffle icon
            // with the Degree premium icon beside it. Only while the
            // adjective category is selected, not other parts of
            // speech and not while searching.
            if (c.tabIndex.value == 1 &&
                c.cardsCategoryId.value == 'adjective' &&
                !c.cardsSearching.value) ...[
              IconButton(
                key: const ValueKey('cards-adjective-shuffle-icon'),
                icon: const Icon(Icons.shuffle),
                tooltip: 'shuffle'.tr,
                onPressed: () => c.cardsShuffleSeed.value =
                    DateTime.now().millisecondsSinceEpoch + 1,
              ),
              DegreeIconButton(
                onPressed: () => Get.to(() => const DegreeScreen()),
              ),
            ],
            // Verb icon at the end of the AppBar on the Cards tab:
            // tap shows every verb's present / past / past
            // participle / ing forms with 5 sentences.
            if (c.tabIndex.value == 1)
              IconButton(
                key: const ValueKey('verb-forms-appbar-icon'),
                icon: const Icon(Icons.table_chart_outlined),
                tooltip: 'verb_forms'.tr,
                onPressed: () => Get.to(() => const VerbFormsScreen()),
              ),
          ],
        ),
        body: IndexedStack(index: c.tabIndex.value, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: c.tabIndex.value,
          onDestinationSelected: (i) => c.tabIndex.value = i,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: 'home'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.style_outlined),
              selectedIcon: const Icon(Icons.style),
              label: 'cards'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.favorite_border),
              selectedIcon: const Icon(Icons.favorite),
              label: 'favorites'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.bar_chart_outlined),
              selectedIcon: const Icon(Icons.bar_chart),
              label: 'progress'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person),
              label: 'profile'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
