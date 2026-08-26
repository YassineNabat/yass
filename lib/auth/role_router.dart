import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'login_page.dart';
import 'package:yass/pages/home.dart';

// TODO: update these import paths to match your actual project structure
import 'package:yass/pages/client/client_home.dart';
import 'package:yass/pages/barber/barber_dashboard.dart';
import 'package:yass/pages/admin/admin_dashboard.dart';

/// Looks up the logged-in user's role in Firestore and shows the
/// matching dashboard. Use this as the destination after login/signup,
/// and as the `home:` of MaterialApp wrapped in an auth check (see AuthGate).
class RoleRouter extends StatelessWidget {
  const RoleRouter({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return FutureBuilder<String?>(
      future: authService.getCurrentUserRole(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final role = snapshot.data;

        switch (role) {
          case 'admin':
            return const AdminDashboard();
          case 'barber':
            return const BarberDashboard();
          case 'client':
            return const HomePage();
          default:
            // No role found (e.g. user doc missing) — send back to login.
            return const LoginPage();
        }
      },
    );
  }
}

/// Top-level auth gate: listens to Firebase auth state and decides
/// whether to show LoginPage or RoleRouter. Use this as your
/// MaterialApp's `home:` instead of RoleRouter directly.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return StreamBuilder(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return const RoleRouter();
        }

        return const LoginPage();
      },
    );
  }
}