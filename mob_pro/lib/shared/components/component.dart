// ignore_for_file: avoid_print, use_function_type_syntax_for_parameters, non_constant_identifier_names, sized_box_for_whitespace, avoid_types_as_parameter_names

import 'package:flutter/material.dart';

Widget defaultbutton({
  double width = 230.0,
  double redius = 30.0,
  double height = 50.0,
  required VoidCallback function,
  required String text,
  bool isuppercase = true,
}) =>
    Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(redius),
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [
                0.1,
                0.4,
              ],
              colors: [
                Colors.white.withOpacity(0.5),
                Color.fromARGB(255, 2, 78, 197).withOpacity(0.5),
              ])),
      width: width,
      height: height,
      child: MaterialButton(
        onPressed: function,
        child: Text(
          isuppercase ? text.toUpperCase() : text,
          style: const TextStyle(
              color: Colors.black87,
              fontSize: 20.0,
              fontWeight: FontWeight.bold),
        ),
      ),
    );

Widget defultformfield({
  double width = double.infinity,
  double redius = 30.0,
  double height = 65.0,
  IconData? suffix,
  VoidCallback? suffixpressed,
  VoidCallback? function,
  bool ispassword = false,
  String? Function(String? val)? validate,
  required TextEditingController controller,
  required TextInputType type,
  String? label,
  String? hint,
  IconData? prefix,
}) =>
    Container(
      width: width,
      height: height,
      child: TextFormField(
        validator: validate,
        controller: controller,
        keyboardType: type,
        obscureText: ispassword,
        cursorColor: Colors.black,
        onFieldSubmitted: (String value) {
          print(value);
        },
        onChanged: (String value) {
          print(value);
        },
        decoration: InputDecoration(
          fillColor: Colors.white54.withOpacity(0.4),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25.7),
              borderSide:
                  const BorderSide(width: 0.0, style: BorderStyle.none)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25.7),
              borderSide:
                  const BorderSide(width: 0.0, style: BorderStyle.none)),

          contentPadding: const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 0.0),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black),
          hintText: hint,
          hintStyle: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
          prefixIcon: IconTheme(
              data: const IconThemeData(
                color: Color.fromARGB(255, 2, 78, 197),
              ),
              child: Icon(prefix)),
          suffixIcon: suffix != null
              ? IconButton(
                  onPressed: function,
                  icon: IconTheme(
                      data: const IconThemeData(
                        color: Color.fromARGB(255, 2, 78, 197),
                      ),
                      child: Icon(suffix)))
              : null,
          filled: true,
          // border : InputBorder.none,
        ),
      ),
    );

Widget defaultbuttonhuge({
  double width = 250.0,
  double redius = 30.0,
  double height = 60.0,
  required VoidCallback function,
  required String text,
  bool isuppercase = true,
}) =>
    Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(redius),
        color: Colors.white54.withOpacity(0.6),
      ),
      width: width,
      height: height,
      child: MaterialButton(
        onPressed: function,
        child: Text(
          isuppercase ? text.toUpperCase() : text,
          style: const TextStyle(
              color: Colors.black87,
              fontSize: 20.0,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
