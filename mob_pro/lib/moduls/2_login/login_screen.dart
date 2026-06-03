// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../constant.dart';
import '../../shared/components/component.dart';
import '../../shared/widget/backgroundimage.dart';
import '../driver/dmyorder.dart';
import '../driver/singupdri.dart';
import '../layot/layot.dart';
import '../user/sign_up_screen.dart';
import '../user/user_preferences.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  var passwordcontroller = TextEditingController();
  var emailcontroller = TextEditingController();
  var formkey = GlobalKey<FormState>();
  bool ispassword = true;
  String token = '';
  String FirstName = '';
  String lastName = '';
  String image = '';
  String phone = '';
  String emailll = '';
  String DrName = '';
  String emaillld = '';
  String DrPhone = '';

  Future<String> loginu(String email, String password) async {
    try {
      var headers = {'Accept': 'application/json'};
      var request = http.MultipartRequest('POST', Uri.parse('$url/loginUser'));
      request.fields.addAll({'email': email, 'password': password});

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 201) {
        var responseBody = await response.stream.bytesToString();
        var data = jsonDecode(responseBody);

        token = data['token'].toString();
        FirstName = data['user']['FirstName'].toString();
        lastName = data['user']['lastName'].toString();
        image = data['user']['image'].toString();
        phone = data['user']['UsPhone'].toString();
        emailll = data['user']['email'].toString();
        await UserPreferences.setToken(token);
        await UserPreferences.setFirstName(FirstName);
        await UserPreferences.setLastName(lastName);
        await UserPreferences.setImage(image);
        await UserPreferences.setPhone(phone);
        await UserPreferences.setEmail(emailll);

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const layot()),
        );
        return 'Accept Account';
      } else {
        print(await response.stream.bytesToString());
        return 'not Found Account';
      }
    } catch (error) {
      print("An error occurred As User : $error");
      showDialog<void>(
        context: context,
        barrierDismissible: true,
        builder: (BuildContext dialogContext) {
          return SizedBox(
            width: 500,
            height: 250,
            child: AlertDialog(
              backgroundColor: Colors.blue.shade100.withOpacity(0.9),
              title: const Text(
                'An Error Occurred :',
                style: TextStyle(color: Colors.black),
              ),
              content: const Text(
                'Please try again later.',
                style: TextStyle(color: Colors.black),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext); // Close the dialog
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        },
      );
      return 'error';
    }
  }

  Future<void> logind(String email, String password) async {
    try {
      var headers = {'Accept': 'application/json'};
      var request =
          http.MultipartRequest('POST', Uri.parse('$url/loginDriver'));
      request.fields.addAll({'email': email, 'password': password});

      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        var data = jsonDecode(responseBody);

        token = data['token'].toString();
        DrName = data['driver']['DrName'].toString();
        DrPhone = data['driver']['DrPhone'].toString();
        emailll = data['driver']['email'].toString();
        image = data['driver']['image'].toString();

        await UserPreferences.setToken(token);
        await UserPreferences.setDrName(DrName);
        await UserPreferences.setDrPhone(DrPhone);
        await UserPreferences.setImage(image);
        await UserPreferences.setEmail(emailll);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const dmyorder(),
          ),
        );
      } else {
        print(await response.stream.bytesToString());
        String res = '${response.statusCode}';

        //معلومات مو مقبولة
        if (res == '422') {
          showDialog<void>(
            context: context,
            barrierDismissible: true,
            builder: (BuildContext dialogContext) {
              return SizedBox(
                width: 500,
                height: 250,
                child: AlertDialog(
                  backgroundColor: Colors.blue.shade100.withOpacity(0.9),
                  title: const Text(
                    'Registration Failed :',
                    style: TextStyle(color: Colors.black),
                  ),
                  content: const Text(
                    'Please enter all information correctly',
                    style: TextStyle(color: Colors.black),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext); // Close the dialog
                      },
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          );
        }

        //لا وجود للحساب
        if (res == '401') {
          showDialog<void>(
            context: context,
            barrierDismissible: true,
            builder: (BuildContext dialogContext) {
              return SizedBox(
                width: 500,
                height: 250,
                child: AlertDialog(
                  backgroundColor: Colors.blue.shade100.withOpacity(0.9),
                  title: const Text(
                    'Registration Failed :',
                    style: TextStyle(color: Colors.black),
                  ),
                  content: const Text(
                    'Email or Password is Worng',
                    style: TextStyle(color: Colors.black),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext); // Close the dialog
                      },
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          );
        }
      }
    } catch (error) {
      print("An error occurred As Driver: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      const backgroundimage(),
      Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: SingleChildScrollView(
            padding:
                EdgeInsets.symmetric(horizontal: 16.0), // Responsive padding
            child: Form(
              key: formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Gopharma title
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          children: <Widget>[
                            // النص الخلفي بلون الحواف
                            Transform.translate(
                              offset: const Offset(-2, -2),
                              // تعيين التحويل لتحقيق حواف زرقاء
                              child: const Text(
                                'Gopharma',
                                style: TextStyle(
                                  height: 3,
                                  color: Colors.blue,
                                  // لون الحواف
                                  fontSize: 40.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FontStyle.italic,
                                  letterSpacing: 1,
                                  fontFamily: 'Courgette',
                                ),
                              ),
                            ),
                            // النص الأمامي الذي يتغطى على الحواف

                            const Text(
                              'Gopharma',
                              style: TextStyle(
                                height: 3,
                                color: Colors.white70,
                                fontSize: 40.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                                letterSpacing: 1,
                                fontFamily: 'Courgette',
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Image.asset(
                          'images/mid.png',
                          height: 75,
                          width: 50,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),

                  // Email field
                  defultformfield(
                    controller: emailcontroller,
                    type: TextInputType.emailAddress,
                    //label: 'Email Address',
                    hint: 'email@gmail.com',
                    validate: (String? value) {
                      if (value!.isEmpty) {
                        return 'Email address must not be empty';
                      }
                      return null;
                    },
                    prefix: Icons.email_rounded,
                    suffix: Icons.email_rounded,
                  ),
                  const SizedBox(
                      height: 20), // Adding some space between fields

                  // Password field
                  defultformfield(
                    validate: (String? value) {
                      if (value!.isEmpty) {
                        return 'Please enter at least 8 characters';
                      }
                      return null;
                    },
                    controller: passwordcontroller,
                    type: TextInputType.visiblePassword,
                    //label: 'Password',
                    hint: '**********',
                    ispassword: ispassword,
                    prefix: Icons.lock,
                    suffix:
                        ispassword ? Icons.visibility_off : Icons.visibility,
                    function: () {
                      setState(() {
                        ispassword = !ispassword;
                      });
                    },
                  ),
                  const SizedBox(
                      height: 30), // Adding space before login button

                  // Login button
                  defaultbutton(
                    function: () async {
                      if (formkey.currentState!.validate()) {
                        print(emailcontroller.text);
                        print(passwordcontroller.text);
                      }
                      if (await loginu(
                              emailcontroller.text, passwordcontroller.text) ==
                          'not Found Account') {
                        await logind(
                            emailcontroller.text, passwordcontroller.text);
                      }
                    },
                    text: 'Login',
                  ),
                  const SizedBox(height: 55), // Space before the sign-up option

                  // Sign-up option
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'If you don\'t have an account',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(width: 5),
                        TextButton(
                          onPressed: () {
                            showDialog<void>(
                              context: context,
                              barrierDismissible: true,
                              builder: (BuildContext dialogContext) {
                                return AlertDialog(
                                  backgroundColor:
                                      Colors.blue.shade100.withOpacity(0.9),
                                  title: const Text(
                                    'Select Role:',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const Signupscreen(),
                                                ),
                                              );
                                            },
                                            child: const Text(
                                              'Customer',
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.black),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const Signupdri(),
                                                ),
                                              );
                                            },
                                            child: const Text(
                                              'Driver',
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.black),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Text(
                            'Signup',
                            style: TextStyle(
                              fontSize: 13,
                              decorationStyle: TextDecorationStyle.solid,
                              color: Colors.greenAccent[700],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
