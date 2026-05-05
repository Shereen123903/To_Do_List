import 'package:flutter/material.dart';


// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  CustomTextField({
    super.key,
    required this.fieldName,
    required this.minNumLine,
    required this.maxNumLine,
    required this.controller,
    required this.keyboardType,
    required this.filledColor,
     this.icon,
     this.labelName,
    
  });
  String fieldName;
  TextEditingController controller;
  
  int minNumLine;
  int maxNumLine;
  String ?labelName;
  Icon ?icon;
  TextInputType keyboardType;
  Color filledColor;

  @override
  Widget build(BuildContext context) {
    final colorAccess=Theme.of(context).colorScheme ;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          null ??fieldName,
          
          style:  TextStyle(fontSize: 14, color: colorAccess.outline,fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 13),
        TextField(
          minLines: minNumLine,
          maxLines: maxNumLine,
          keyboardType:keyboardType ,
          controller: controller,
          
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color:  colorAccess.surfaceContainer)
            ),
            labelText:null??labelName,
            labelStyle:TextStyle(color: colorAccess.outline),
            icon:null?? icon,
            
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              
            ),

            filled: true,
            fillColor: filledColor,
          ),
        ),
      ],
    );
  }
}
