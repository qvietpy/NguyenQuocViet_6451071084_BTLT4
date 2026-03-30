import 'package:flutter/material.dart';
import '../widget/booking_form_widget.dart';

class BookingScreen extends StatelessWidget {
  BookingScreen({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ĐẶT LỊCH HẸN - 6451071084'),
        backgroundColor: const Color(0xFF2D424A),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: BookingFormWidget(formKey: _formKey),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE67E22), // Màu cam như mẫu
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          ),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Đặt lịch thành công!')),
              );
            }
          },
          child: const Text("Xác nhận Đặt lịch",
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}