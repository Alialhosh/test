class Item {
  final String id;
  final String title;
  final String description;
  final String category;
  final String location;
  final String contactInfo;
  final String postedBy;
  final DateTime postedAt;
  final List<String> imageUrls;
  final ItemCondition condition;
  bool isAvailable;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.location,
    required this.contactInfo,
    required this.postedBy,
    required this.postedAt,
    this.imageUrls = const [],
    this.condition = ItemCondition.good,
    this.isAvailable = true,
  });
}

enum ItemCondition {
  excellent,
  good,
  acceptable,
}

extension ItemConditionExt on ItemCondition {
  String get arabicLabel {
    switch (this) {
      case ItemCondition.excellent:
        return 'ممتاز';
      case ItemCondition.good:
        return 'كويس';
      case ItemCondition.acceptable:
        return 'مقبول';
    }
  }
}
