import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Cần thêm package intl vào pubspec.yaml
import '../util/validators.dart';

class BookingFormWidget extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const BookingFormWidget({super.key, required this.formKey});

  @override
  State<BookingFormWidget> createState() => _BookingFormWidgetState();
}

class _BookingFormWidgetState extends State<BookingFormWidget> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedService = 'Kiểm tra tổng quát';

  // Hàm chọn ngày
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Hàm chọn giờ
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text("Chọn ngày", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          // TextFormField giả lập nút bấm để hiện DatePicker
          TextFormField(
            readOnly: true,
            onTap: () => _selectDate(context),
            decoration: InputDecoration(
              hintText: _selectedDate == null
                  ? 'Select Date'
                  : DateFormat('dd/MM/yyyy').format(_selectedDate!),
              border: const OutlineInputBorder(),
              suffixIcon: const Icon(Icons.calendar_month, color: Color(0xFF8D6E63)),
            ),
            // Logic validate ngày
            validator: (_) => AppValidators.validateBookingDate(_selectedDate),
          ),
          const SizedBox(height: 20),

          const Text("Chọn giờ", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextFormField(
            readOnly: true,
            onTap: () => _selectTime(context),
            decoration: InputDecoration(
              hintText: _selectedTime == null
                  ? 'Chọn giờ'
                  : _selectedTime!.format(context),
              border: const OutlineInputBorder(),
              suffixIcon: const Icon(Icons.access_time),
            ),
          ),
          const SizedBox(height: 20),

          const Text("Chọn dịch vụ", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _selectedService,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: ['Kiểm tra tổng quát', 'Dịch vụ 2', 'Dịch vụ 3'].map((String val) {
              return DropdownMenuItem<String>(value: val, child: Text(val));
            }).toList(),
            onChanged: (val) => setState(() => _selectedService = val),
            validator: AppValidators.validateService,
          ),
        ],
      ),
    );
  }
}