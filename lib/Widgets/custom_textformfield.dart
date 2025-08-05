import 'package:flutter/material.dart';

class CustomTextformfield
 extends StatelessWidget {
  String? labelText;
  String? Function(String?)? validator;
  Function(String)? onChanged;
  AutovalidateMode? autovalidateMode;
  TextInputType? keyboardType;
  bool? obscureText;
  CustomTextformfield
  ({super.key,this.labelText,this.keyboardType,this.autovalidateMode,this.validator,this.onChanged,this.obscureText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextFormField(
        obscureText:obscureText=false ,
        
        keyboardType: keyboardType ?? TextInputType.text,
        
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator:validator ,
        onChanged:onChanged ,
        decoration: InputDecoration(
          labelText:labelText ,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12)
          ),
        ),
      ),
        
      
    );
  }
}