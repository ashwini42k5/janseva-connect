import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _auth = AuthService();

  bool isLogin = true;
  bool loading = false;
  bool hidePassword = true;
  String? error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      loading = true;
      error = null;
    });

    final email = _email.text.trim();
    final password = _password.text.trim();
    final result = isLogin
        ? await _auth.signIn(email, password)
        : await _auth.signUp(email, password, name: _name.text.trim());

    if (!mounted) return;
    setState(() {
      loading = false;
      error = result;
    });
    // On success, AuthGate shows the home screen automatically.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Align(
                      alignment: Alignment.centerRight,
                      child: LanguageToggle(),
                    ),
                    const Icon(Icons.account_balance,
                        size: 64, color: Color(0xFF1B5E20)),
                    const SizedBox(height: 12),
                    Text(context.tr('app_name'),
                        style: const TextStyle(
                            fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<bool>(
                        segments: [
                          ButtonSegment(
                              value: true,
                              label: Text(context.tr('tab_login'))),
                          ButtonSegment(
                              value: false,
                              label: Text(context.tr('tab_signup'))),
                        ],
                        selected: {isLogin},
                        onSelectionChanged: (s) => setState(() {
                          isLogin = s.first;
                          error = null;
                        }),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                        isLogin
                            ? context.tr('login_sub')
                            : context.tr('signup_sub'),
                        style: const TextStyle(color: Colors.black54)),
                    const SizedBox(height: 20),
                    if (!isLogin) ...[
                      TextFormField(
                        controller: _name,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: context.tr('name'),
                          prefixIcon: const Icon(Icons.person_outline),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return context.tr('err_name');
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                    TextFormField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: context.tr('email'),
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return context.tr('err_email_empty');
                        }
                        if (!v.contains('@')) {
                          return context.tr('err_email_invalid');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _password,
                      obscureText: hidePassword,
                      decoration: InputDecoration(
                        labelText: context.tr('password'),
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(hidePassword
                              ? Icons.visibility_off
                              : Icons.visibility),
                          onPressed: () =>
                              setState(() => hidePassword = !hidePassword),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return context.tr('err_pw_empty');
                        }
                        if (v.length < 6) return context.tr('err_pw_short');
                        return null;
                      },
                    ),
                    if (!isLogin) ...[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _confirm,
                        obscureText: hidePassword,
                        decoration: InputDecoration(
                          labelText: context.tr('confirm_pw'),
                          prefixIcon: const Icon(Icons.lock_outline),
                        ),
                        validator: (v) {
                          if (v != _password.text) {
                            return context.tr('err_pw_match');
                          }
                          return null;
                        },
                      ),
                    ],
                    if (error != null) ...[
                      const SizedBox(height: 12),
                      Text(error!,
                          style: const TextStyle(color: Colors.red),
                          textAlign: TextAlign.center),
                    ],
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton(
                        onPressed: loading ? null : submit,
                        child: loading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white),
                              )
                            : Text(isLogin
                                ? context.tr('login_btn')
                                : context.tr('signup_btn')),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}