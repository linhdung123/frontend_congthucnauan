import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../Service/NguoiDungService.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();

  final _tenDangNhapController = TextEditingController();
  final _matKhauController = TextEditingController();
  final _emailController = TextEditingController();
  final _xacNhanMatKhauController = TextEditingController();

  final _nguoiDungService = NguoiDungService();

  bool _isLoginMode = true;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6C5CE7),
              Color(0xFFA29BFE),
              Color(0xFFFD79A8),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            24,
            MediaQuery.of(context).padding.top + 40,
            24,
            40,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildLogo(),
                const SizedBox(height: 24),
                _buildTitle(),
                const SizedBox(height: 40),

                _buildInput(
                  controller: _tenDangNhapController,
                  label: 'Tên đăng nhập',
                  icon: Icons.person,
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Vui lòng nhập tên đăng nhập';
                    }
                    if (!_isLoginMode && v.length < 3) {
                      return 'Ít nhất 3 ký tự';
                    }
                    return null;
                  },
                ),

                if (!_isLoginMode) ...[
                  const SizedBox(height: 16),
                  _buildInput(
                    controller: _emailController,
                    label: 'Email',
                    icon: Icons.email,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Vui lòng nhập email';
                      }
                      if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
                          .hasMatch(v)) {
                        return 'Email không hợp lệ';
                      }
                      return null;
                    },
                  ),
                ],

                const SizedBox(height: 16),
                _buildInput(
                  controller: _matKhauController,
                  label: 'Mật khẩu',
                  icon: Icons.lock,
                  obscureText: true,
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Vui lòng nhập mật khẩu';
                    }
                    if (!_isLoginMode && v.length < 6) {
                      return 'Ít nhất 6 ký tự';
                    }
                    return null;
                  },
                ),

                if (!_isLoginMode) ...[
                  const SizedBox(height: 16),
                  _buildInput(
                    controller: _xacNhanMatKhauController,
                    label: 'Xác nhận mật khẩu',
                    icon: Icons.lock_outline,
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Vui lòng xác nhận mật khẩu';
                      }
                      if (v != _matKhauController.text) {
                        return 'Mật khẩu không khớp';
                      }
                      return null;
                    },
                  ),
                ],

                const SizedBox(height: 32),
                _buildSubmitButton(),
                const SizedBox(height: 20),
                _buildSwitchMode(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= UI COMPONENTS =================

  Widget _buildLogo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.restaurant_menu,
        size: 60,
        color: Colors.white,
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'Công Thức Nấu Ăn',
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: const Color(0xFF6C5CE7)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    if (_isLoading) {
      return const CircularProgressIndicator(color: Colors.white);
    }

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _isLoginMode ? _handleLogin : _handleRegister,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF6C5CE7),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        child: Text(
          _isLoginMode ? 'Đăng Nhập' : 'Đăng Ký',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildSwitchMode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _isLoginMode
              ? 'Bạn chưa có tài khoản? '
              : 'Đã có tài khoản? ',
          style: TextStyle(color: Colors.white.withOpacity(0.8)),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _isLoginMode = !_isLoginMode;
            });
            _formKey.currentState?.reset();
          },
          child: Text(
            _isLoginMode ? 'Đăng ký' : 'Đăng nhập',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  // ================= LOGIC =================

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final res = await _nguoiDungService.login(
      _tenDangNhapController.text,
      _matKhauController.text,
    );

    setState(() => _isLoading = false);

    if (res.success) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      _showError(res.message);
    }
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final res = await _nguoiDungService.register(
      _tenDangNhapController.text,
      _emailController.text,
      _matKhauController.text,
    );

    setState(() => _isLoading = false);

    if (res.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công!'),
          backgroundColor: Colors.green,
        ),
      );
      setState(() => _isLoginMode = true);
      _formKey.currentState?.reset();
    } else {
      _showError(res.message);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg.isNotEmpty ? msg : 'Có lỗi xảy ra'),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    _tenDangNhapController.dispose();
    _matKhauController.dispose();
    _emailController.dispose();
    _xacNhanMatKhauController.dispose();
    super.dispose();
  }
}
