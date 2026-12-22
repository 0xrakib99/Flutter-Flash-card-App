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
            ListTile(
              leading: const Icon(Icons.brightness_6_outlined),
              title: Text('theme'.tr),
              trailing: DropdownButton<String>(
                value: c.themeModeName.value,
                items: [
                  DropdownMenuItem(
                    value: 'system',
                    child: Text('theme_system'.tr),
                  ),
                  DropdownMenuItem(
                    value: 'light',
                    child: Text('theme_light'.tr),
                  ),
                  DropdownMenuItem(value: 'dark', child: Text('theme_dark'.tr)),
                ],
                onChanged: (v) {
                  if (v != null) c.setThemeMode(v);
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.animation_outlined),
              title: Text('animated_theme'.tr),
              subtitle: Text(animatedThemeLabels[c.animatedTheme.value] ?? ''),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final id in animatedThemeIds)
                    ChoiceChip(
                      key: ValueKey('animated-theme-$id'),
                      label: Text(animatedThemeLabels[id] ?? id),
                      selected: c.animatedTheme.value == id,
                      onSelected: (_) => c.setAnimatedTheme(id),
                    ),
                ],
              ),
            ),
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
              subtitle: Text('${'about_text'.tr}\n${'version'.tr}: 1.0.0+4'),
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
