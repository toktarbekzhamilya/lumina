import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/favorites_store.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  bool submitted = false;
  bool _hidePassword = true;
  bool _isLoading = false;

  final _formKey = GlobalKey<FormState>();

  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();

  @override
  void initState() {
    super.initState();

    _checkSession();

    nameC.addListener(_onTyping);
    emailC.addListener(_onTyping);
    passC.addListener(_onTyping);
  }

  void _checkSession() {
    final loggedIn = AuthService.isLoggedIn();
    if (!mounted) return;

    if (loggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, '/home');
      });
    }
  }

  void _onTyping() {
    if (!submitted) return;
    setState(() {});
  }

  @override
  void dispose() {
    nameC.removeListener(_onTyping);
    emailC.removeListener(_onTyping);
    passC.removeListener(_onTyping);

    nameC.dispose();
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  bool _isValidEmail(String v) {
    final s = v.trim();
    final re = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return re.hasMatch(s);
  }

  Future<void> _submit() async {
    setState(() => submitted = true);
    _formKey.currentState!.validate();

    final ok = (_nameError() == null) &&
        (_emailError() == null) &&
        (_passError() == null);

    if (!ok) return;

    setState(() => _isLoading = true);

    try {
      if (isLogin) {
        final success = await AuthService.login(
          email: emailC.text.trim(),
          password: passC.text,
        );

        if (!mounted) return;

        if (success) {
          await FavoritesStore.load();

          if (!mounted) return;
          Navigator.pushReplacementNamed(context, '/home');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Incorrect email or password'),
            ),
          );
        }
      } else {
        final success = await AuthService.register(
          name: nameC.text.trim(),
          email: emailC.text.trim(),
          password: passC.text,
        );

        if (!mounted) return;

        if (!success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not create account. Email may already exist.'),
            ),
          );
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created ✅ Now sign in'),
          ),
        );

        setState(() {
          isLogin = true;
          submitted = false;
          _hidePassword = true;
          passC.clear();
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String? _nameError() {
    if (isLogin) return null;
    if (!submitted) return null;
    if (nameC.text.trim().isEmpty) return 'Enter your name';
    return null;
  }

  String? _emailError() {
    if (!submitted) return null;
    final v = emailC.text.trim();
    if (v.isEmpty) return 'Enter your email';
    if (!_isValidEmail(v)) return 'Enter a valid email';
    return null;
  }

  String? _passError() {
    if (!submitted) return null;
    final v = passC.text;
    if (v.trim().isEmpty) return 'Enter your password';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  InputDecoration _dec(
      String hint, {
        required bool hasError,
        Widget? suffix,
      }) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: hasError ? Colors.red : const Color(0xFFE8E8E8),
          width: 1.2,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: hasError ? Colors.red : const Color(0xFF6B8E6E),
          width: 1.4,
        ),
      ),
      suffixIcon: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    final nameErr = _nameError();
    final emailErr = _emailError();
    final passErr = _passError();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEFE6D6),
              Color(0xFFF6D8DE),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        isLogin ? 'Sign In' : 'Sign Up',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2E3A2D),
                        ),
                      ),
                      const SizedBox(height: 18),

                      Row(
                        children: [
                          Expanded(
                            child: _TabBtn(
                              text: 'Sign in',
                              active: isLogin,
                              onTap: () {
                                setState(() {
                                  isLogin = true;
                                  submitted = false;
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _TabBtn(
                              text: 'Sign up',
                              active: !isLogin,
                              onTap: () {
                                setState(() {
                                  isLogin = false;
                                  submitted = false;
                                });
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      if (!isLogin) ...[
                        if (nameErr != null) ...[
                          Text(
                            nameErr,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                        ] else
                          const SizedBox(height: 6),

                        TextFormField(
                          controller: nameC,
                          decoration: _dec(
                            'Name',
                            hasError: nameErr != null,
                          ),
                          validator: (_) => null,
                        ),
                        const SizedBox(height: 16),
                      ],

                      if (emailErr != null) ...[
                        Text(
                          emailErr,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                      ] else
                        const SizedBox(height: 6),

                      TextFormField(
                        controller: emailC,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _dec(
                          'Email',
                          hasError: emailErr != null,
                        ),
                        validator: (_) => null,
                      ),
                      const SizedBox(height: 16),

                      if (passErr != null) ...[
                        Text(
                          passErr,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                      ] else
                        const SizedBox(height: 6),

                      TextFormField(
                        controller: passC,
                        obscureText: _hidePassword,
                        decoration: _dec(
                          'Password',
                          hasError: passErr != null,
                          suffix: IconButton(
                            splashRadius: 18,
                            highlightColor: Colors.transparent,
                            splashColor: Colors.transparent,
                            onPressed: () {
                              setState(() => _hidePassword = !_hidePassword);
                            },
                            icon: Icon(
                              _hidePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 20,
                              color: const Color(0xFF2E3A2D),
                            ),
                          ),
                        ),
                        validator: (_) => null,
                      ),

                      const SizedBox(height: 22),

                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF3C7D2),
                            foregroundColor: const Color(0xFF2E3A2D),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                              : Text(
                            isLogin ? 'Sign In' : 'Sign Up',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextButton(
                        onPressed: () {
                          setState(() {
                            isLogin = !isLogin;
                            submitted = false;
                          });
                        },
                        child: Text(
                          isLogin
                              ? "Don't have an account? Sign up!"
                              : 'Have an account? Log in!',
                          style: const TextStyle(
                            color: Color(0xFF2E3A2D),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabBtn extends StatelessWidget {
  final String text;
  final bool active;
  final VoidCallback onTap;

  const _TabBtn({
    required this.text,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF2E3A2D) : const Color(0xFFF4F4F4),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black12),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: active ? Colors.white : const Color(0xFF2E3A2D),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}