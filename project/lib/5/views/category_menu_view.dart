import 'package:flutter/material.dart';
import '../models/category.dart';
import '../utils/mock_data.dart';
import '../widgets/bottom_label.dart';

class CategoryMenuView extends StatefulWidget {
  const CategoryMenuView({Key? key}) : super(key: key);

  @override
  State<CategoryMenuView> createState() => _CategoryMenuViewState();
}

class _CategoryMenuViewState extends State<CategoryMenuView> {
  late List<Category> _categories;

  @override
  void initState() {
    super.initState();
    _categories = getMockCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8), // Màu nền xám xanh nhạt
      appBar: AppBar(
        title: const Text('Category Menu - 6451071005'),
        backgroundColor: Colors.blue,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Expansion Menu',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Using ExpansionPanelList',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: ExpansionPanelList(
                  elevation: 1,
                  expansionCallback: (int index, bool isExpanded) {
                    setState(() {
                      // Đảo ngược trạng thái hiện tại của panel được click
                      _categories[index].isExpanded =
                          !_categories[index].isExpanded;
                    });
                  },
                  children: _categories.map<ExpansionPanel>((
                    Category category,
                  ) {
                    return ExpansionPanel(
                      canTapOnHeader: true,
                      headerBuilder: (BuildContext context, bool isExpanded) {
                        return ListTile(
                          title: Text(
                            category.title,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        );
                      },
                      body: Column(
                        children: category.items.map((item) {
                          return ListTile(
                            leading: Text(
                              item.icon,
                              style: const TextStyle(fontSize: 22),
                            ),
                            title: Text(item.name),
                          );
                        }).toList(),
                      ),
                      isExpanded: category.isExpanded,
                    );
                  }).toList(),
                ),
              ),
            ),
            const Center(child: BottomLabel(text: 'StatefulWidget Management')),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
