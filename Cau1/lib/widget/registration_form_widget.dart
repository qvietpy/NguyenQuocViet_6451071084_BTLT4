import 'package:flutter/material.dart';
import '../util/validators.dart';

class RegistrationFormWidget extends StatefulWidget {
  const RegistrationFormWidget({super.key});

  @override
  State<RegistrationFormWidget> createState() => _RegistrationFormWidgetState();
}

class _RegistrationFormWidgetState extends State<RegistrationFormWidget> {
  final _formKey = GlobalKey<FormState>();
  bool _isAgreed = true;
  bool _isFormValid = false;
  bool _isPasswordHidden = true;

  void _updateFormState() {
    setState(() {
      _isFormValid = _formKey.currentState?.validate() ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Form(
        key: _formKey,
        onChanged: _updateFormState,
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Đã có tài khoản?", style: TextStyle(fontSize: 12, color: Colors.black54)),
                  GestureDetector(
                    onTap: () {},
                    child: const Text("Đăng nhập",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                children: [
                  const Icon(Icons.account_circle, size: 90, color: Color(0xFF2D424A)),
                  const Center(child: Text("Account Circle", style: TextStyle(color: Colors.grey, fontSize: 13))),
                  const SizedBox(height: 30),

                  // Họ và tên
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Họ và tên',
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.check, color: Colors.green),
                    ),
                    validator: AppValidators.validateName,
                  ),
                  const SizedBox(height: 20),

                  // Email
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.check, color: Colors.green),
                    ),
                    validator: AppValidators.validateEmail,
                  ),
                  const SizedBox(height: 20),

                  // Mật khẩu
                  TextFormField(
                    obscureText: _isPasswordHidden,
                    obscuringCharacter: '●',
                    decoration: InputDecoration(
                      labelText: 'Mật khẩu',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordHidden = !_isPasswordHidden;
                          });
                        },
                      ),
                    ),
                    validator: AppValidators.validatePassword,
                  ),

                  CheckboxListTile(
                    value: _isAgreed,
                    onChanged: (val) {
                      setState(() => _isAgreed = val ?? false);
                      _updateFormState();
                    },
                    title: const Text("Tôi đồng ý với các Điều khoản & Chính sách",
                        style: TextStyle(fontSize: 13)),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 20),

                  // Nút Đăng Ký
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: (_isFormValid && _isAgreed) ? () {} : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE6B37E),
                        shape: const StadiumBorder(),
                      ),
                      child: const Text("Đăng Ký",
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}