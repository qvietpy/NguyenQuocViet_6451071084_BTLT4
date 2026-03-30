import 'package:flutter/material.dart';
import '../util/validators.dart';

class SurveyFormWidget extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const SurveyFormWidget({super.key, required this.formKey});

  @override
  State<SurveyFormWidget> createState() => _SurveyFormWidgetState();
}

class _SurveyFormWidgetState extends State<SurveyFormWidget> {
  final List<String> _availableInterests = [
    'Phim ảnh (Movies)', 'Thể thao (Sports)', 'Âm nhạc (Music)', 'Du lịch (Travel)'
  ];

  List<String> _selectedInterests = [];
  String _satisfactionLevel = 'Hài lòng (Satisfied)';

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction, // Tự động xóa lỗi khi tương tác
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text("SỞ THÍCH (INTERESTS)",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),

          // FormField giúp Validator hoạt động với Checkbox
          FormField<List<String>>(
            initialValue: _selectedInterests,
            validator: (value) => AppValidators.validateInterests(value ?? []), // Sử dụng validator từ AppValidators
            builder: (FormFieldState<List<String>> state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ..._availableInterests.map((interest) {
                    return CheckboxListTile(
                      secondary: _getIcon(interest),
                      title: Text(interest),
                      value: _selectedInterests.contains(interest),
                      onChanged: (bool? selected) {
                        setState(() {
                          if (selected == true) {
                            _selectedInterests.add(interest);
                          } else {
                            _selectedInterests.remove(interest);
                          }
                          state.didChange(_selectedInterests); // Thông báo thay đổi để validate lại
                        });
                      },
                      controlAffinity: ListTileControlAffinity.trailing,
                    );
                  }),
                  if (state.hasError) // Hiển thị lỗi nếu danh sách rỗng
                    Padding(
                      padding: const EdgeInsets.only(left: 15, top: 5),
                      child: Text(state.errorText!,
                          style: const TextStyle(color: Colors.red, fontSize: 12)),
                    ),
                ],
              );
            },
          ),

          const SizedBox(height: 20),
          const Text("MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),

          ...['Hài lòng (Satisfied)', 'Bình thường (Neutral)', 'Chưa hài lòng (Unsatisfied)'].map((level) {
            return RadioListTile<String>(
              title: Text(level),
              value: level,
              groupValue: _satisfactionLevel,
              onChanged: (val) => setState(() => _satisfactionLevel = val!),
            );
          }),

          const SizedBox(height: 20),
          const Text("GHI CHÚ THÊM (ADDITIONAL NOTES)",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 10),
          TextFormField(
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Ghi chú thêm...',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Icon _getIcon(String interest) {
    if (interest.contains('Movies')) return const Icon(Icons.movie);
    if (interest.contains('Sports')) return const Icon(Icons.sports_soccer);
    if (interest.contains('Music')) return const Icon(Icons.music_note);
    return const Icon(Icons.location_on);
  }
}