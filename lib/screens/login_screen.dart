// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';  // AuthService'i import ediyoruz
import 'package:fluttertoast/fluttertoast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final AuthService _authService = AuthService(); // AuthService örneği
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();

  bool _isLogin = true; // true = giriş, false = kayıt
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack,
    ));

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_slideController);

    _slideController.forward();
  }

  Future<void> _handleAuth() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Lütfen tüm alanları doldurun!");
      return;
    }
    if (!_isLogin && _nameController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Lütfen adınızı girin!");
      return;
    }

    setState(() { _isLoading = true; });

    final user = _isLogin
        ? await _authService.loginUser(_emailController.text.trim(), _passwordController.text)
        : await _authService.registerUser(_emailController.text.trim(), _passwordController.text, _nameController.text.trim());

    setState(() { _isLoading = false; });

    if (user != null) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE3F2FD), Color(0xFF81C784), Color(0xFF4FC3F7)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SlideTransition(
              position: _slideAnimation,
              child: AnimatedBuilder(
                animation: _opacityAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _opacityAnimation.value,
                    child: Container(
                      margin: const EdgeInsets.all(20),
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Logo
                          Container(
                            width: 40,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF4FC3F7), Color(0xFF81C784)],
                              ),
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Wasser',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                          Text(
                            _isLogin ? 'Hesabınıza Giriş Yapın' : 'Yeni Hesap Oluşturun',
                            style: const TextStyle(fontSize: 14, color: Color(0xFF4FC3F7)),
                          ),
                          const SizedBox(height: 30),

                          if (!_isLogin)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: TextField(
                                controller: _nameController,
                                decoration: InputDecoration(
                                  labelText: 'Ad Soyad',
                                  prefixIcon: const Icon(Icons.person, color: Color(0xFF4FC3F7)),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: const BorderSide(color: Color(0xFF4FC3F7), width: 2),
                                  ),
                                ),
                              ),
                            ),

                          TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: 'E-posta',
                              prefixIcon: const Icon(Icons.email, color: Color(0xFF4FC3F7)),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(color: Color(0xFF4FC3F7), width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          TextField(
                            controller: _passwordController,
                            obscureText: !_isPasswordVisible,
                            decoration: InputDecoration(
                              labelText: 'Şifre',
                              prefixIcon: const Icon(Icons.lock, color: Color(0xFF4FC3F7)),
                              suffixIcon: IconButton(
                                icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: const Color(0xFF4FC3F7)),
                                onPressed: () { setState(() { _isPasswordVisible = !_isPasswordVisible; }); },
                              ),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(color: Color(0xFF4FC3F7), width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),

                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _handleAuth,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4FC3F7),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                elevation: 5,
                              ),
                              child: _isLoading
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : Text(_isLogin ? 'Giriş Yap' : 'Kayıt Ol', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                            ),
                          ),
                          const SizedBox(height: 20),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(_isLogin ? 'Hesabınız yok mu? ' : 'Zaten hesabınız var mı? ', style: TextStyle(color: Colors.grey[600])),
                              TextButton(
                                onPressed: () { setState(() { _isLogin = !_isLogin; }); },
                                child: Text(_isLogin ? 'Kayıt Ol' : 'Giriş Yap', style: const TextStyle(color: Color(0xFF4FC3F7), fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          if (_isLogin)
                            TextButton(
                              onPressed: () async {
                                if (_emailController.text.isNotEmpty) {
                                  await _authService.resetPassword(_emailController.text.trim());
                                } else {
                                  Fluttertoast.showToast(msg: "Lütfen e-posta adresinizi girin!");
                                }
                              },
                              child: const Text('Şifremi Unuttum', style: TextStyle(color: Color(0xFF4FC3F7), decoration: TextDecoration.underline)),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
