import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'study_screen.dart';

Future<void> showDeckNameDialog({Deck? deck}) async {
  final c = Get.find<AppController>();
  final controller = TextEditingController(text: deck?.name ?? '');
  final formKey = GlobalKey<FormState>();
  await Get.dialog(
    AlertDialog(
      title: Text(deck == null ? 'create_deck'.tr : 'rename'.tr),
      content: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: 'deck_name'.tr),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'required'.tr : null,
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: Text('cancel'.tr)),
        FilledButton(
          onPressed: () async {
            if (!formKey.currentState!.validate()) return;
            if (deck == null) {
              final created = await c.createDeck(controller.text);
              Get.back();
              Get.to(() => DeckScreen(deckId: created.id));
            } else {
              await c.renameDeck(deck, controller.text);
              Get.back();
            }
          },
          child: Text('save'.tr),
        ),
      ],
    ),
  );
}

Future<void> showCardDialog(Deck deck, {WordCard? card}) async {
  final c = Get.find<AppController>();
  final word = TextEditingController(text: card?.word ?? '');
  final meaning = TextEditingController(text: card?.meaning ?? '');
  final pos = TextEditingController(text: card?.pos ?? '');
  final example = TextEditingController(text: card?.example ?? '');
  final exampleBn = TextEditingController(text: card?.exampleBn ?? '');
  final formKey = GlobalKey<FormState>();
  String? req(String? v) =>
      (v == null || v.trim().isEmpty) ? 'required'.tr : null;
  await Get.dialog(
    AlertDialog(
      title: Text(card == null ? 'add_card'.tr : 'edit_card'.tr),
      content: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: word,
                autofocus: true,
                decoration: InputDecoration(labelText: 'word'.tr),
                validator: req,
              ),
              TextFormField(
                controller: meaning,
                decoration: InputDecoration(labelText: 'meaning'.tr),
                validator: req,
              ),
              TextFormField(
                controller: pos,
                decoration: InputDecoration(labelText: 'part_of_speech'.tr),
              ),
              TextFormField(
                controller: example,
                decoration: InputDecoration(labelText: 'example'.tr),
                maxLines: 2,
              ),
              TextFormField(
                controller: exampleBn,
                decoration: InputDecoration(labelText: 'example_bn'.tr),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: Text('cancel'.tr)),
        FilledButton(
          onPressed: () async {
            if (!formKey.currentState!.validate()) return;
            if (card == null) {
              await c.addCard(
                deck,
                word: word.text,
                meaning: meaning.text,
                pos: pos.text,
                example: example.text,
                exampleBn: exampleBn.text,
              );
            } else {
              await c.editCard(
                deck,
                card,
                word: word.text,
                meaning: meaning.text,
                pos: pos.text,
                example: example.text,
                exampleBn: exampleBn.text,
              );
            }
            Get.back();
          },
          child: Text('save'.tr),
        ),
      ],
    ),
  );
}

class DeckScreen extends StatelessWidget {
  final String deckId;
  const DeckScreen({super.key, required this.deckId});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Obx(() {
      final deck = c.decks.firstWhereOrNull((d) => d.id == deckId);
      if (deck == null) {
        return Scaffold(
          appBar: AppBar(title: Text('my_decks'.tr)),
          body: Center(child: Text('no_results'.tr)),
        );
      }
      return Scaffold(
        appBar: AppBar(
          title: Text(deck.name),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'rename'.tr,
              onPressed: () => showDeckNameDialog(deck: deck),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'delete'.tr,
              onPressed: () async {
                if (await confirmDialog(
                  'delete'.tr,
                  'delete_deck_confirm'.tr,
                )) {
                  await c.deleteDeck(deck);
                  Get.back();
                }
              },
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => showCardDialog(deck),
          icon: const Icon(Icons.add),
          label: Text('add_card'.tr),
        ),
        body: deck.cards.isEmpty
            ? EmptyState(icon: Icons.style_outlined, message: 'empty_deck'.tr)
            : ListView(
                padding: const EdgeInsets.only(bottom: 88),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: FilledButton.icon(
                      onPressed: () => Get.to(
                        () => StudyScreen(title: deck.name, cards: deck.cards),
                      ),
                      icon: const Icon(Icons.play_arrow),
                      label: Text('${'study'.tr} (${deck.cards.length})'),
                    ),
                  ),
                  for (final card in deck.cards)
                    ListTile(
                      leading: CircleAvatar(
                        child: Text(
                          card.word.isEmpty ? '?' : card.word[0].toUpperCase(),
                        ),
                      ),
                      title: Text(card.word),
                      subtitle: Text(
                        card.meaning,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (v) async {
                          if (v == 'edit') {
                            showCardDialog(deck, card: card);
                          } else if (v == 'delete') {
                            if (await confirmDialog(
                              'delete'.tr,
                              'delete_card_confirm'.tr,
                            )) {
                              await c.deleteCard(deck, card);
                            }
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(value: 'edit', child: Text('edit'.tr)),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('delete'.tr),
                          ),
                        ],
                      ),
                      onTap: () => Get.to(
                        () => StudyScreen(
                          title: deck.name,
                          cards: deck.cards,
                          startIndex: deck.cards.indexOf(card),
                        ),
                      ),
                    ),
                ],
              ),
      );
    });
  }
}
