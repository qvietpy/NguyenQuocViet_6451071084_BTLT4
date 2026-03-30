class AppValidators {
  //Phải chọn ít nhất 1 sở thích
  static String? validateInterests(List<String> selectedInterests) {
    if (selectedInterests.isEmpty) {
      return 'Bạn phải chọn ít nhất 1 sở thích';
    }
    return null;
  }

  // // Giữ lại các validator từ bài trước nếu cần dùng chung
  // static String? validateNote(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return 'Vui lòng nhập ghi chú';
  //   }
  //   return null;
  // }
}