import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({super.key,this.buttonName,this.onTap});
  String? buttonName;
  VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
              width: double.infinity,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8),
                
              ),
              child: Center(child: Text(buttonName!,style: TextStyle(color: const Color.fromARGB(255, 16, 51, 79)),)),
            ),
    );
  }
}