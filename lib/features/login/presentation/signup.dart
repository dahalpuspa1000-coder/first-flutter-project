import 'package:flutter/material.dart';
import 'package:flutterapp/Widgets/custom_elevatedbuttom.dart';
import 'package:flutterapp/Widgets/custom_textformfield.dart';
import 'package:flutterapp/core/utils/String_const.dart';
import 'package:flutterapp/core/utils/color_const.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       leading: IconButton(onPressed: (){

       }, icon: Icon(Icons.arrow_back_ios)),
      ),
    body: SingleChildScrollView(
      
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(signupstr,style: TextStyle(fontSize: 40),),
            
            SizedBox(
              height: 20,
            ),
            Text(requireinfostr),
            SizedBox(
              height: 40,
            ),
           CustomTextformfield(
            validator: (value) {
              if(value!.isEmpty){
                return validatorNamestr;
              }
              else{
                return null;
              }
            },
            
            labelText:firstNameStr ,
           ),
           SizedBox(
            height: 40,
           ),
            CustomTextformfield(
            labelText:lastnamestr ,
           ),
           SizedBox(
            height: 40,
           ),
           CustomTextformfield(
            labelText: registrationstr,
           ),

         SizedBox(
          height: 40,
         ),
         CustomElevatedbotton(
          backgroundColor: primarycolor,
          foregroundColor:secondarycolor ,

          child:Text(continuestr),
          onPressed: () {
            
          },
         ),
          ],
        ),
      ),
    ),
    );
  }
}