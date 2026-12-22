// Core data models for Flash Cards.

class WordCard {
  final String id;
  final String word;
  final String meaning;
  final String pos;
  final String example;
  final String exampleBn;
  final String categoryId;
  final bool isCustom;
  final String? deckId;

  const WordCard({
    required this.id,
    required this.word,
    required this.meaning,
    required this.pos,
    required this.example,
    this.exampleBn = '',
    required this.categoryId,
    this.isCustom = false,
    this.deckId,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'word': word,
    'meaning': meaning,
    'pos': pos,
    'example': example,
    'exampleBn': exampleBn,
  };

  factory WordCard.fromJson(Map<String, dynamic> j, String deckId) => WordCard(
    id: j['id'] as String,
    word: j['word'] as String? ?? '',
    meaning: j['meaning'] as String? ?? '',
    pos: j['pos'] as String? ?? '',
    example: j['example'] as String? ?? '',
    exampleBn: j['exampleBn'] as String? ?? '',
    categoryId: 'custom',
    isCustom: true,
    deckId: deckId,
  );
}

class Category {
  final String id;
  final String nameEn;
  final String nameBn;
  final String icon; // material icon name key, mapped in UI
  const Category(this.id, this.nameEn, this.nameBn, this.icon);
}

class Deck {
  final String id;
  String name;
  final List<WordCard> cards;
  int updatedAt;

  Deck({
    required this.id,
    required this.name,
    List<WordCard>? cards,
    int? updatedAt,
  }) : cards = cards ?? [],
       updatedAt = updatedAt ?? DateTime.now().millisecondsSinceEpoch;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'updatedAt': updatedAt,
    'cards': cards.map((c) => c.toJson()).toList(),
  };

  factory Deck.fromJson(Map<String, dynamic> j) {
    final id = j['id'] as String;
    return Deck(
      id: id,
      name: j['name'] as String? ?? 'Deck',
      updatedAt: (j['updatedAt'] as num?)?.toInt() ?? 0,
      cards: ((j['cards'] as List?) ?? [])
          .map(
            (e) => WordCard.fromJson(Map<String, dynamic>.from(e as Map), id),
          )
          .toList(),
    );
  }
}

class KnownEntry {
  final bool known;
  final int updatedAt;
  const KnownEntry(this.known, this.updatedAt);
  Map<String, dynamic> toJson() => {'known': known, 'updatedAt': updatedAt};
  factory KnownEntry.fromJson(Map<String, dynamic> j) => KnownEntry(
    j['known'] as bool? ?? false,
    (j['updatedAt'] as num?)?.toInt() ?? 0,
  );
}

class QuizResult {
  final int dateMs;
  final int score;
  final int total;
  const QuizResult(this.dateMs, this.score, this.total);
  Map<String, dynamic> toJson() => {
    'dateMs': dateMs,
    'score': score,
    'total': total,
  };
  factory QuizResult.fromJson(Map<String, dynamic> j) => QuizResult(
    (j['dateMs'] as num?)?.toInt() ?? 0,
    (j['score'] as num?)?.toInt() ?? 0,
    (j['total'] as num?)?.toInt() ?? 0,
  );
}
