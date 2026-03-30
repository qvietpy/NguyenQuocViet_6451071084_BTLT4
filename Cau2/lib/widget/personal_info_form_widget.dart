import 'package:flutter/material.dart';
import '../util/validators.dart';

class PersonalInfoFormWidget extends StatefulWidget {
  final GlobalKey<FormState> formKey; // Nhận key từ Screen

  const PersonalInfoFormWidget({super.key, required this.formKey});

  @override
  State<PersonalInfoFormWidget> createState() => _PersonalInfoFormWidgetState();
}

class _PersonalInfoFormWidgetState extends State<PersonalInfoFormWidget> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  String _gender = 'Nam';
  String _maritalStatus = 'Kết hôn';
  double _income = 15.0;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey, // Gán key được truyền vào
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text("Họ và tên", style: TextStyle(fontWeight: FontWeight.bold)),
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(hintText: 'Nhập tên của bạn'),
            validator: AppValidators.validateName,
          ),
          const SizedBox(height: 20),

          const Text("Tuổi", style: TextStyle(fontWeight: FontWeight.bold)),
          TextFormField(
            controller: _ageController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Nhập tuổi của bạn'),
            validator: AppValidators.validateAge,
          ),
          const SizedBox(height: 20),

          const Text("Giới tính", style: TextStyle(fontWeight: FontWeight.bold)),
          DropdownButtonFormField<String>(
            value: _gender,
            decoration: const InputDecoration(border: UnderlineInputBorder()),
            items: ['Nam', 'Nữ', 'Khác'].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (val) => setState(() => _gender = val!),
          ),
          const SizedBox(height: 20),

          const Text("Tình trạng hôn nhân", style: TextStyle(fontWeight: FontWeight.bold)),
          RadioListTile(
            title: const Text("Độc thân"),
            value: "Độc thân",
            groupValue: _maritalStatus,
            onChanged: (val) => setState(() => _maritalStatus = val.toString()),
          ),
          RadioListTile(
            title: const Text("Kết hôn"),
            value: "Kết hôn",
            groupValue: _maritalStatus,
            onChanged: (val) => setState(() => _maritalStatus = val.toString()),
          ),
          RadioListTile(
            title: const Text("Ly hôn"),
            value: "Ly hôn",
            groupValue: _maritalStatus,
            onChanged: (val) => setState(() => _maritalStatus = val.toString()),
          ),
          const SizedBox(height: 20),

          Text("Mức thu nhập: ${_income.toInt()} tr VND",
              style: const TextStyle(fontWeight: FontWeight.bold)),
          Slider(
            value: _income,
            min: 0,
            max: 30,
            divisions: 30,
            onChanged: (val) => setState(() => _income = val),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text("0\ntr VND"), Text("10\ntr VND"), Text("20\ntr VND"), Text("30\ntr VND")],
            ),
          ),
        ],
      ),
    );
  }
}