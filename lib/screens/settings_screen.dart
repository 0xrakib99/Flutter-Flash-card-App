import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../controllers/app_controller.dart';
import '../services/store.dart';
import '../widgets/animated_theme.dart';
import '../widgets/common.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Scaffold(
      appBar: AppAppBar(title: 'settings'.tr),
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              key: ValueKey('name-${c.profileName.value}'),
              initialValue: c.profileName.value,
              decoration: InputDecoration(
                labelText: 'name'.tr,
                hintText: 'name_hint'.tr,
                prefixIcon: const Icon(Icons.person_outline),
                border: const OutlineInputBorder(),
              ),
              onFieldSubmitted: c.setProfileName,
              onChanged: c.setProfileName,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.language),
              title: Text('language'.tr),
              trailing: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'bn', label: Text('বাংলা')),
                  ButtonSegment(value: 'en', label: Text('English')),
                ],
                selected: {c.language.value},
                onSelectionChanged: (s) => c.setLanguage(s.first),
              ),
            ),
            const SizedBox(height: 8),
            _ThemePicker(controller: c),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.flag_outlined),
              title: Text('daily_goal'.tr),
              subtitle: Slider(
                value: c.dailyGoal.value.toDouble(),
                min: 5,
                max: 100,
                divisions: 19,
                label: '${c.dailyGoal.value}',
                onChanged: (v) => c.setDailyGoal(v.round()),
              ),
              trailing: Text('${c.dailyGoal.value}'),
            ),
            ListTile(
              leading: const Icon(Icons.volume_up_outlined),
              title: Text('tts_speed'.tr),
              subtitle: Slider(
                value: c.ttsRate.value,
                min: 0.2,
                max: 0.9,
                divisions: 14,
                onChanged: c.setTtsRate,
              ),
              trailing: IconButton(
                icon: const Icon(Icons.play_arrow),
                tooltip: 'listen'.tr,
                onPressed: () => c.speak('Learning English is fun'),
              ),
            ),
            const Divider(),
            SwitchListTile(
              secondary: const Icon(Icons.notifications_outlined),
              title: Text('reminder'.tr),
              value: c.reminderOn.value,
              onChanged: (v) async {
                final ok = await c.setReminder(v);
                if (!ok && v) {
                  Get.snackbar(
                    'app_name'.tr,
                    'tts_unavailable'.tr,
                    snackPosition: SnackPosition.BOTTOM,
                  );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: Text('reminder_time'.tr),
              trailing: Text(
                '${c.reminderHour.value.toString().padLeft(2, '0')}:${c.reminderMinute.value.toString().padLeft(2, '0')}',
              ),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay(
                    hour: c.reminderHour.value,
                    minute: c.reminderMinute.value,
                  ),
                );
                if (picked != null) {
                  await c.setReminder(
                    c.reminderOn.value,
                    hour: picked.hour,
                    minute: picked.minute,
                  );
                }
              },
            ),
            const Divider(),
            Text('backup'.tr, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => _export(context, c),
              icon: const Icon(Icons.upload_file_outlined),
              label: Text('export_backup'.tr),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => _import(context, c),
              icon: const Icon(Icons.download_outlined),
              label: Text('import_backup'.tr),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text('about'.tr),
              subtitle: Text('${'about_text'.tr}\n${'version'.tr}: 1.0.0+10'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _export(BuildContext context, AppController c) async {
    try {
      final json = const JsonEncoder.withIndent(
        '  ',
      ).convert(c.store.exportBackup());
      final bytes = Uint8List.fromList(utf8.encode(json));
      if (kIsWeb) {
        await SharePlus.instance.share(
          ShareParams(
            files: [
              XFile.fromData(
                bytes,
                name: 'flashcards-backup.json',
                mimeType: 'application/json',
              ),
            ],
          ),
        );
      } else {
        final dir = await getTemporaryDirectory();
        final file = File('${dir.path}/flashcards-backup.json');
        await file.writeAsBytes(bytes);
        await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));
      }
    } catch (_) {
      Get.snackbar(
        'app_name'.tr,
        'export_failed'.tr,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _import(BuildContext context, AppController c) async {
    try {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      if (picked.isEmpty) return;
      final bytes = await picked.first.readAsBytes();
      final decoded = jsonDecode(utf8.decode(bytes));
      final backup = Store.validateBackup(decoded);
      final preview = Store.backupPreview(backup);
      final confirmed = await Get.dialog<bool>(
        AlertDialog(
          title: Text('import_backup'.tr),
          content: Text(
            '${'import_confirm'.tr}\n\n'
            '${'favorites'.tr}: ${preview['favorites']}\n'
            '${'learned'.tr}: ${preview['known']}\n'
            '${'my_decks'.tr}: ${preview['decks']} (${preview['cards']} ${'words'.tr})',
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(result: false),
              child: Text('cancel'.tr),
            ),
            FilledButton(
              onPressed: () => Get.back(result: true),
              child: Text('save'.tr),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
      await c.store.importBackup(backup);
      c.reload();
      await Get.updateLocale(Locale(c.language.value));
      Get.changeThemeMode(c.themeMode);
      Get.snackbar(
        'app_name'.tr,
        'import_done'.tr,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (_) {
      Get.snackbar(
        'app_name'.tr,
        'import_failed'.tr,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}

/// Appearance section: clear Light / Dark / System choice on top,
/// then the 15 animated themes (plus None) as an icon grid with a
/// live preview, English + Bangla name and a selected check.
class _ThemePicker extends StatelessWidget {
  final AppController controller;
  const _ThemePicker({required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    // Obx here (not only in the parent) so theme selection rebuilds
    // the grid check immediately when a card is tapped.
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.brightness_6_outlined),
            title: Text('theme'.tr),
            subtitle: Text(
              animatedThemeLabels[c.animatedTheme.value] ?? '',
              key: const ValueKey('selected-animated-theme'),
            ),
          ),
          SegmentedButton<String>(
            key: const ValueKey('theme-mode-picker'),
            segments: [
              ButtonSegment(
                value: 'system',
                icon: const Icon(Icons.phone_android_outlined),
                label: Text('theme_system'.tr),
              ),
              ButtonSegment(
                value: 'light',
                icon: const Icon(Icons.light_mode_outlined),
                label: Text('theme_light'.tr),
              ),
              ButtonSegment(
                value: 'dark',
                icon: const Icon(Icons.dark_mode_outlined),
                label: Text('theme_dark'.tr),
              ),
            ],
            selected: {c.themeModeName.value},
            onSelectionChanged: (s) => c.setThemeMode(s.first),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.animation_outlined, color: scheme.primary),
              const SizedBox(width: 8),
              Text(
                'animated_theme'.tr,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 600 ? 5 : 3;
              return GridView.builder(
                key: const ValueKey('animated-theme-grid'),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: animatedThemeIds.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.82,
                ),
                itemBuilder: (context, i) {
                  final id = animatedThemeIds[i];
                  final selected = c.animatedTheme.value == id;
                  final accent = animatedThemeAccents[id] ?? scheme.primary;
                  final names = animatedThemeNames[id] ?? (id, '');
                  return Material(
                    key: ValueKey('animated-theme-$id'),
                    color: scheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => c.setAnimatedTheme(id),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selected
                                ? scheme.primary
                                : scheme.outlineVariant,
                            width: selected ? 2.4 : 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  AnimatedThemePreview(themeId: id),
                                  if (selected)
                                    Positioned(
                                      top: 6,
                                      right: 6,
                                      child: Container(
                                        key: ValueKey(
                                          'animated-theme-check-$id',
                                        ),
                                        padding: const EdgeInsets.all(3),
                                        decoration: BoxDecoration(
                                          color: scheme.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          size: 15,
                                          color: scheme.onPrimary,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(6, 7, 6, 8),
                              child: Column(
                                children: [
                                  Icon(
                                    animatedThemeIcons[id],
                                    size: 20,
                                    color: accent,
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    names.$1,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: textTheme.labelLarge?.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                  Text(
                                    names.$2,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: textTheme.labelMedium?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
