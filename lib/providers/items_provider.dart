import 'package:flutter/foundation.dart';
import '../models/item.dart';

class ItemsProvider extends ChangeNotifier {
  final List<Item> _items = [
    Item(
      id: '1',
      title: 'كنبة 3 أشخاص',
      description: 'كنبة قديمة بس كويسة، عندي ٥ سنين، اللي يجيها يخدها بلاش',
      category: 'furniture',
      location: 'طرابلس - عين زارة',
      contactInfo: '0912345678',
      postedBy: 'أبو خالد',
      postedAt: DateTime.now().subtract(const Duration(hours: 2)),
      condition: ItemCondition.acceptable,
    ),
    Item(
      id: '2',
      title: 'تلفزيون ٣٢ بوصة',
      description: 'تلفزيون سامسونج شغال بس عندي واحد أكبر منه، بلاش للي يحتاجه',
      category: 'electronics',
      location: 'بنغازي - الصابري',
      contactInfo: '0923456789',
      postedBy: 'أم محمد',
      postedAt: DateTime.now().subtract(const Duration(hours: 5)),
      condition: ItemCondition.good,
    ),
    Item(
      id: '3',
      title: 'كتب دراسية ابتدائي',
      description: 'كتب المرحلة الابتدائية من الصف ١ لـ ٣، كلها نظيفة تقريباً',
      category: 'books',
      location: 'مصراتة - الميناء',
      contactInfo: '0934567890',
      postedBy: 'فاطمة العربي',
      postedAt: DateTime.now().subtract(const Duration(days: 1)),
      condition: ItemCondition.good,
    ),
    Item(
      id: '4',
      title: 'ملابس أطفال بنات ٣-٥ سنين',
      description: 'عندي كيس ملابس بنت، بنتي كبرت عليها، كلها نظيفة ومكواة',
      category: 'clothes',
      location: 'طرابلس - جنزور',
      contactInfo: '0945678901',
      postedBy: 'سمية',
      postedAt: DateTime.now().subtract(const Duration(days: 2)),
      condition: ItemCondition.excellent,
    ),
    Item(
      id: '5',
      title: 'طقم طبخ كامل',
      description: 'قدور وطاسات استانلس ستيل، عندي طقم جديد، خذوا هذا بلاش',
      category: 'kitchen',
      location: 'الزاوية',
      contactInfo: '0956789012',
      postedBy: 'الحاجة خديجة',
      postedAt: DateTime.now().subtract(const Duration(days: 3)),
      condition: ItemCondition.good,
    ),
    Item(
      id: '6',
      title: 'دراجة أطفال',
      description: 'دراجة حمراء لولد ٤-٦ سنين، ولدي كبر عليها، شغالة تمام',
      category: 'toys',
      location: 'طرابلس - السياحية',
      contactInfo: '0967890123',
      postedBy: 'عمر الفيتوري',
      postedAt: DateTime.now().subtract(const Duration(days: 1)),
      condition: ItemCondition.good,
    ),
  ];

  String _selectedCategory = 'all';
  String _searchQuery = '';

  List<Item> get items {
    var filtered = _items.where((item) => item.isAvailable).toList();
    if (_selectedCategory != 'all') {
      filtered = filtered.where((item) => item.category == _selectedCategory).toList();
    }
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((item) =>
        item.title.contains(_searchQuery) ||
        item.description.contains(_searchQuery) ||
        item.location.contains(_searchQuery)
      ).toList();
    }
    return filtered;
  }

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  int get totalItems => _items.where((i) => i.isAvailable).length;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void addItem(Item item) {
    _items.insert(0, item);
    notifyListeners();
  }

  void markAsTaken(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      _items[index].isAvailable = false;
      notifyListeners();
    }
  }
}
