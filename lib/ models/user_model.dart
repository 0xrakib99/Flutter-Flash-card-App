class UserModel {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final int streakDays;
  final int totalCardsLearned;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    this.streakDays = 0,
    this.totalCardsLearned = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      photoUrl: json['photoUrl'],
      streakDays: json['streakDays'] ?? 0,
      totalCardsLearned: json['totalCardsLearned'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'streakDays': streakDays,
      'totalCardsLearned': totalCardsLearned,
    };
  }
}