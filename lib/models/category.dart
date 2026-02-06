class NewsCategory {
  final String id;
  final String name;
  final String icon;
  final bool isSelected;

  NewsCategory({
    required this.id,
    required this.name,
    required this.icon,
    this.isSelected = false,
  });

  NewsCategory copyWith({
    String? id,
    String? name,
    String? icon,
    bool? isSelected,
  }) {
    return NewsCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
