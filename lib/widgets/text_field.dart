import 'package:flutter/material.dart';

import '../utils/color_assets.dart';

class TheTextField extends StatelessWidget {
   final String hintText ;
   TextEditingController controller;
   TheTextField ({required this.hintText, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextField(
        controller: controller,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 20,
          color: AppColors.black,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          prefixIcon: Icon(Icons.person),
          fillColor: AppColors.white,
          filled: true,

        ),
      ),
    );
  }
}
