import 'package:e_commerce_font_end/logical/AdminPage.dart';
import 'package:e_commerce_font_end/logical/Auth_service.dart';
import 'package:e_commerce_font_end/logical/UserPage.dart';
import 'package:e_commerce_font_end/ui/LoginPage.dart';
import 'package:e_commerce_font_end/ui/RegistratioPage.dart';
import 'package:e_commerce_font_end/unit/Navbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthService()..loadToken(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E-Commerce Frontend',
        theme: ThemeData(useMaterial3: true),
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginPage(),
          '/register': (_) => const RegisterPage(),
          '/admin': (_) => const AdminPage(),
          '/user': (_) => const Navbar(),
        },
      ),
    );
  }
}

// import 'package:e_commerce_font_end/logical/Auth_service.dart';
// import 'package:e_commerce_font_end/ui/OrderHistory.dart';
// import 'package:e_commerce_font_end/ui/Profile.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// void main(){
//    runApp(
//     Provider<AuthService>(
//       create: (_) => AuthService(),
//       child: Main(),
//     ),
//   );
// }

// class Main extends StatelessWidget {
//   const Main({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: ProfilePage() ,
//     );
//   }
// }