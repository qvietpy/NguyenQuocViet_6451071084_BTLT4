class AppValidators {
  //Ngày không được trong quá khứ
  static String? validateBookingDate(DateTime? selectedDate) {
    if (selectedDate == null) {
      return 'Vui lòng chọn ngày';
    }
    final now = DateTime.now();
    // Tạo bản sao ngày hiện tại chỉ lấy Năm-Tháng-Ngày để so sánh
    final today = DateTime(now.year, now.month, now.day);
    if (selectedDate.isBefore(today)) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }

  static String? validateService(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng chọn dịch vụ';
    }
    return null;
  }
}