import '../models/category.dart';

List<Category> getMockCategories() {
  return [
    Category(
      title: 'Fruits',
      isExpanded: true, // Mở sẵn menu đầu tiên giống trong ảnh
      items: [
        CategoryItem(name: 'Apple', icon: '🍎'),
        CategoryItem(name: 'Banana', icon: '🍌'),
        CategoryItem(name: 'Orange', icon: '🍊'),
      ],
    ),
    Category(
      title: 'Vegetables',
      items: [
        CategoryItem(name: 'Carrot', icon: '🥕'),
        CategoryItem(name: 'Broccoli', icon: '🥦'),
      ],
    ),
    Category(
      title: 'Drinks',
      items: [
        CategoryItem(name: 'Water', icon: '💧'),
        CategoryItem(name: 'Juice', icon: '🧃'),
      ],
    ),
  ];
}
