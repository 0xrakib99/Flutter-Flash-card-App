class FlashcardModel {
  final String id;
  final String question;
  final String answer;
  final String category;
  bool isBookmarked;

  FlashcardModel({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    this.isBookmarked = false,
  });

  factory FlashcardModel.fromJson(Map<String, dynamic> json) {
    return FlashcardModel(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
      category: json['category'] ?? '',
      isBookmarked: json['isBookmarked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'answer': answer,
      'category': category,
      'isBookmarked': isBookmarked,
    };
  }
}