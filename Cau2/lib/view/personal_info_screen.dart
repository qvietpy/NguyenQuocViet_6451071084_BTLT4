import 'package:flutter/material.dart';
import '../widget/personal_info_form_widget.dart';

class PersonalInfoScreen extends StatelessWidget {
  PersonalInfoScreen({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Text('FORM THÔNG TIN CÁ NHÂN - 6451071084',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF2D424A),
        foregroundColor: Colors.white,
      ),
      body: PersonalInfoFormWidget(formKey: _formKey),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2D424A),
        child: const Icon(Icons.save, color: Colors.white),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Nếu hợp lệ (tên không trống, tuổi > 0)
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Thông tin cá nhân đã được lưu'),
                backgroundColor: Colors.green,
              ),
            );
          } else {
            // Nếu không hợp lệ, các dòng thông báo lỗi màu đỏ sẽ hiện ra dưới TextField
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Vui lòng kiểm tra lại thông tin!'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
      ),
    );
  }
}