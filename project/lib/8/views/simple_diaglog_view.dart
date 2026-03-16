import 'package:flutter/material.dart';
import '../models/option_model.dart';
import '../utils/mock_data.dart';
import '../widgets/custom_dialog_button.dart';

class SimpleDialogView extends StatefulWidget {
  const SimpleDialogView({super.key});

  @override
  State<SimpleDialogView> createState() => _SimpleDialogViewState();
}

class _SimpleDialogViewState extends State<SimpleDialogView> {
  final List<OptionModel> _options = getDialogOptions();

  // Hàm xử lý khi bấm nút hiện Dialog
  Future<void> _showMyDialog() async {
    // Gọi hàm showDialog và đợi (await) kết quả trả về
    final String? selectedValue = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text(
            'Choose an option - 6451071005',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          children: _options.map((option) {
            return SimpleDialogOption(
              onPressed: () {
                // Đóng Dialog và truyền giá trị của Option về lại hàm showDialog
                Navigator.pop(context, option.value);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(option.title, style: const TextStyle(fontSize: 16)),
              ),
            );
          }).toList(),
        );
      },
    );

    // Nếu người dùng chọn 1 option (không bấm ra ngoài để tắt)
    if (selectedValue != null && mounted) {
      // Ẩn SnackBar cũ (nếu có) trước khi hiện cái mới
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      // Hiện SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Selected: $selectedValue'),
          backgroundColor: Colors.deepPurple, // Màu tím giống trong ảnh mẫu
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Dialog Demo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: CustomDialogButton(
          onPressed: _showMyDialog, // Gắn hàm _showMyDialog vào nút bấm
        ),
      ),
    );
  }
}
