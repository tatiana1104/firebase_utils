import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'home_view.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return SignInScreen(
            providers: [
              EmailAuthProvider(),
              // Aquí puedes agregar más proveedores de autenticación si lo deseas
            ],
            headerBuilder: (context, constraints, shrinkOffset) {
              return const Center(
                child: Icon(
                  Icons.cloud_upload,
                  size: 80,
                  color: Colors.blue
                )
              );
            },
          );
        }
        return const HomeView();
      }
        
      );
  }
}

