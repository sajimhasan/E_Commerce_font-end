import 'package:e_commerce_font_end/logical/Auth_service.dart';
import 'package:e_commerce_font_end/unit/Navbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);

    return Scaffold(
     
      body: Navbar(),
    );
  }
}