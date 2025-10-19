import 'package:flutter/material.dart';

class Fevoritepage extends StatefulWidget {
  const Fevoritepage({super.key});

  @override
  State<Fevoritepage> createState() => _FevoritepageState();
}

class _FevoritepageState extends State<Fevoritepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Your Fevorite Section",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              "this is not main so same batter !! ",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }
}
