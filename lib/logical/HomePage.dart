import 'package:e_commerce_font_end/logical/AdminPage.dart';
import 'package:e_commerce_font_end/logical/UserPage.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String jwt;
  final List<String> roles;
  const HomePage({super.key, required this.jwt, required this.roles});

  @override
  Widget build(BuildContext context) {
    final isAdmin = roles.any((r) => r.toLowerCase().contains('admin'));
    final isUser = roles.any((r) => r.toLowerCase().contains('user') || r.toLowerCase().contains('customer'));

    // choose landing page based on role priority (admin first)
    if (isAdmin) {
      return const AdminPage();
    } else if (isUser) {
      return const UserPage();
    } else {
      // fallback generic page
      return Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: const Center(child: Text('No role assigned. Contact admin.')),
      );
    }
  }
}