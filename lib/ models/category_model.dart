class CategoryItem {
  final String title;
  final String subtitle;
  final String category;
  final int cards;
  final String icon;

  CategoryItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.cards,
    required this.icon,
  });

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      category: json['category'] ?? '',
      cards: json['cards'] ?? 0,
      icon: json['icon'] ?? '',
    );
  }
}