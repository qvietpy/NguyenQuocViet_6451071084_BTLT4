import 'package:flutter/material.dart';
import '../util/validators.dart';
import '../widget/custom_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
  TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  String? _confirmPasswordHint;

  void _validateName(String value) {
    setState(() {
      _nameError = Validators.validateName(value);
    });
  }

  void _validateEmail(String value) {
    setState(() {
      _emailError = Validators.validateEmail(value);
    });
  }

  void _validatePassword(String value) {
    setState(() {
      _passwordError = Validators.validatePassword(value);

      _confirmPasswordError = Validators.validateConfirmPassword(
        _passwordController.text,
        _confirmPasswordController.text,
      );

      _confirmPasswordHint = Validators.validateSpecialCharacterMessage(
        _passwordController.text,
      );
    });
  }

  void _validateConfirmPassword(String value) {
    setState(() {
      _confirmPasswordError = Validators.validateConfirmPassword(
        _passwordController.text,
        value,
      );

      _confirmPasswordHint = Validators.validateSpecialCharacterMessage(
        _passwordController.text,
      );
    });
  }

  bool get _isFormValid {
    return Validators.validateName(_nameController.text) == null &&
        Validators.validateEmail(_emailController.text) == null &&
        Validators.validatePassword(_passwordController.text) == null &&
        Validators.validateConfirmPassword(
          _passwordController.text,
          _confirmPasswordController.text,
        ) ==
            null &&
        Validators.validateSpecialCharacterMessage(_passwordController.text) ==
            null;
  }

  void _submitForm() {
    setState(() {
      _nameError = Validators.validateName(_nameController.text);
      _emailError = Validators.validateEmail(_emailController.text);
      _passwordError = Validators.validatePassword(_passwordController.text);

      _confirmPasswordError = Validators.validateConfirmPassword(
        _passwordController.text,
        _confirmPasswordController.text,
      );

      _confirmPasswordHint = Validators.validateSpecialCharacterMessage(
        _passwordController.text,
      );
    });

    if (_isFormValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool confirmHasError =
        _confirmPasswordError != null && _confirmPasswordError!.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Đăng ký Tài khoản Nâng cao'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Đăng ký Tài khoản',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 28),

            CustomTextField(
              label: 'Họ tên',
              controller: _nameController,
              errorText: _nameError,
              onChanged: _validateName,
            ),
            const SizedBox(height: 20),

            CustomTextField(
              label: 'Email',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              errorText: _emailError,
              onChanged: _validateEmail,
            ),
            const SizedBox(height: 20),

            CustomTextField(
              label: 'Mật khẩu',
              controller: _passwordController,
              obscureText: _obscurePassword,
              errorText: _passwordError,
              onChanged: _validatePassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: const Color(0xFF6B6B6B),
                ),
              ),
            ),
            const SizedBox(height: 20),

            CustomTextField(
              label: 'Xác nhận mật khẩu',
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmPassword,
              errorText: _confirmPasswordError,
              onChanged: _validateConfirmPassword,
              isLabelRed: confirmHasError,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: confirmHasError
                      ? const Color(0xFFB14B4B)
                      : const Color(0xFF6B6B6B),
                ),
              ),
            ),

            if (_confirmPasswordController.text.isNotEmpty &&
                _confirmPasswordHint != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  _confirmPasswordHint!,
                  style: const TextStyle(
                    color: Color(0xFF496373),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF86A8B5),
                  foregroundColor: const Color(0xFFDCE7EA),
                  disabledBackgroundColor: const Color(0xFF86A8B5),
                  disabledForegroundColor: const Color(0xFFDCE7EA),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: const Text(
                  'Đăng ký',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}