import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField ({super.key,this.hintM,this.onChange,this.inputType=TextInputType.text});
  String? hintM;
  Function(String)?onChange;
  TextInputType inputType;
  @override
  Widget build(BuildContext context) {
    return   TextFormField(
              keyboardType: inputType,
              onChanged: onChange,
              cursorColor: Colors.blue,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.blue,width: 2,)
                ),
                hintText:hintM ,
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(8),
                )
              
              ),
            
    )
         ;
  }
}