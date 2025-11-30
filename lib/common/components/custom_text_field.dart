import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({super.key, required this.title, required this.controller, required this.obscure});
  TextEditingController controller;
  String title = '';
  bool obscure = false;

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 1,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: title,
          labelStyle: TextStyle(
            fontSize: 14,
            color: Color.fromRGBO(153, 153, 153, 1),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
            icon: Icon(
              Icons.clear,
              color: Color.fromRGBO(153, 153, 153, 1),
            ),
            onPressed: () {
              controller.clear();
            },
          ) : null,
        ),
      ),
    );
  }
}