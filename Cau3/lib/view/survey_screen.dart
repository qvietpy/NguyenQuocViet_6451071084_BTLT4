import 'package:flutter/material.dart';
import '../widget/survey_form_widget.dart';

class SurveyScreen extends StatelessWidget {
  SurveyScreen({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survey - 6451071084'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: SurveyFormWidget(formKey: _formKey),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue[700],
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            // Kiểm tra validate khi nhấn nút
            if (_formKey.currentState!.validate()) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cảm ơn bạn đã gửi khảo sát!')),
              );
            }
          },
          child: const Text("Gửi Khảo Sát", style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ),
    );
  }
}