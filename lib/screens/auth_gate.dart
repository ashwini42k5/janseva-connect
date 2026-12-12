import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../data/saved_store.dart';
import '../data/schemes_store.dart';
import '../services/admin_service.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';
import 'main_shell.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasData) {
          startSavedListener();
          startSchemesListener();
          checkAdmin();
          return const MainShell();
        }
        stopSavedListener();
        WidgetsBinding.instance.addPostFrameCallback((_) => clearAdmin());
        return const LoginScreen();
      },
    );
  }
}