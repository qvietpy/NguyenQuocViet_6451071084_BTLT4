class Validators {
  static String? validateName(String value) {
    if (value.trim().isEmpty) {
      return 'Vui lòng nhập họ tên';
    }
    return null;
  }

  static String? validateEmail(String value) {
    if (value.trim().isEmpty) {
      return 'Vui lòng nhập email';
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Email không hợp lệ';
    }

    return null;
  }

  static String? validatePassword(String value) {
    if (value.isEmpty) {
      return 'Vui lòng nhập mật khẩu';
    }

    if (value.length < 8) {
      return 'Mật khẩu phải có ít nhất 8 ký tự';
    }

    return null;
  }

  static String? validateConfirmPassword(
      String password,
      String confirmPassword,
      ) {
    if (confirmPassword.isEmpty) {
      return 'Vui lòng xác nhận mật khẩu';
    }

    if (password != confirmPassword) {
      return 'Mật khẩu xác nhận chưa khớp';
    }

    return null;
  }

  static String? validateSpecialCharacterMessage(String password) {
    if (password.isEmpty) return null;

    final specialCharCount =
        RegExp(r'[!@#$%^&*(),.?":{}|<>]').allMatches(password).length;

    if (specialCharCount < 3) {
      return 'Hơi yếu, hãy thêm ký tự đặc biệt';
    }

    return null;
  }
}