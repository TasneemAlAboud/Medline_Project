// ignore_for_file: avoid_print
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../constant.dart';
import '../../shared/components/component.dart';
import '../../shared/widget/backgroundimage.dart';
import '../2_login/login_screen.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen> {
  var fnameController = TextEditingController();
  var lnameController = TextEditingController();
  var ageController = TextEditingController();
  var genderController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var passwordController = TextEditingController();

  var formkey = GlobalKey<FormState>();

  bool ispassword1 = true;
  bool ispassword2 = true;

  String? valuechoose;

  File? selectimage;

  Future _pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      selectimage = File(returnedImage!.path);
    });
  }

  Future<void> sinupu(String fname, String lname, String email, String password,
      String phone, File? image) async {
    try {
      var headers = {'Accept': 'application/json'};
      var request = http.MultipartRequest('POST', Uri.parse('$url/register'));
      request.fields.addAll({
        'FirstName': fname,
        'lastName': lname,
        'email': email,
        'password': password,
        'UsPhone': phone
      });
      request.files
          .add(await http.MultipartFile.fromPath('image', selectimage!.path));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 201) {
        print(await response.stream.bytesToString());
        showDialog<void>(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext dialogContext) {
            return SizedBox(
              width: 500,
              height: 250,
              child: AlertDialog(
                backgroundColor: Colors.blue.shade100.withOpacity(0.9),
                content: const Text(
                  'Your registration was successful!',
                  style: TextStyle(color: Colors.black),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Loginscreen(),
                        ),
                      );
                    },
                    child: const Text('OK'),
                  ),
                ],
              ),
            );
          },
        );
      } else {
        print(await response.stream.bytesToString());
        String res = '${response.statusCode}';

        if (res == '401' || res == '422') {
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
      }
    } catch (error) {
      print("An error occurred: $error");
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
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(
          context,
          MaterialPageRoute(
            builder: (context) => const Loginscreen(),
          ),
        );
        return true;
      },
      child: Stack(children: [
        const backgroundimage(),
        Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Loginscreen(),
                  ),
                );
              },
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Color.fromARGB(255, 2, 78, 197),
                size: 35,
              ),
            ),
            elevation: 0,
            backgroundColor: Colors.transparent,
            title: const Text(
              ''' Register Now .... ''',
              style: TextStyle(
                  color: Colors.white70,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic),
            ),
          ),
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Expanded(
              child: Form(
                key: formkey,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(children: [
                    Center(
                      child: Stack(children: [
                        CircleAvatar(
                          radius: 100,
                          backgroundColor: Colors.white24,
                          child: Stack(
                            children: [
                              if (selectimage != null)
                                GestureDetector(
                                  onTap: () {
                                    showDialog<void>(
                                        context: context,
                                        builder: (BuildContext dialogContext) {
                                          return AlertDialog(
                                            backgroundColor: Colors.transparent,
                                            content: Image.file(selectimage!),
                                          );
                                        });
                                  },
                                  child: ClipOval(
                                    child: Image.file(
                                      selectimage!,
                                      fit: BoxFit.cover,
                                      width: 190,
                                      height: 190,
                                    ),
                                  ),
                                ),
                              if (selectimage == null)
                                IconButton(
                                  splashRadius: 35,
                                  onPressed: () {
                                    _pickImageFromGallery();
                                  },
                                  icon: const Icon(
                                    Icons.image_outlined,
                                    color: Colors.black,
                                    size: 180,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    defultformfield(
                      controller: fnameController,
                      type: TextInputType.name,
                      label: 'your first name',
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return 'your name must not be empty';
                        }
                        return null;
                      },
                      prefix: (Icons.mode_edit_outline_outlined),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    defultformfield(
                      controller: lnameController,
                      type: TextInputType.name,
                      label: 'your last name',
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return 'your name must not be empty';
                        }
                        return null;
                      },
                      prefix: (Icons.mode_edit_outline_outlined),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    defultformfield(
                      controller: phoneController,
                      type: TextInputType.number,
                      label: 'phone number',
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return 'phone number must not be empty';
                        }
                        return null;
                      },
                      prefix: (Icons.phone),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    defultformfield(
                      controller: emailController,
                      type: TextInputType.emailAddress,
                      label: 'email address',
                      hint: 'yourname@gmail.com',
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return 'email address must not be empty';
                        }
                        return null;
                      },
                      prefix: (Icons.email_rounded),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    defultformfield(
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return 'Please enter at least 8 charachters';
                        }
                        return null;
                      },
                      controller: passwordController,
                      type: TextInputType.visiblePassword,
                      label: 'password',
                      ispassword: ispassword1,
                      // hint: '1223gghj',
                      prefix: (Icons.lock),
                      function: () {
                        setState(() {
                          ispassword1 = !ispassword1;
                        });
                      },
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    defaultbutton(
                      function: () async {
                        if (formkey.currentState!.validate()) {
                          print(emailController.text);
                          print(phoneController.text);
                          print(passwordController.text);
                          print(fnameController.text);
                          print(lnameController.text);
                          selectimage!;
                        } else {}
                        await sinupu(
                          fnameController.text,
                          lnameController.text,
                          emailController.text,
                          passwordController.text,
                          phoneController.text,
                          selectimage!,
                        );
                      },
                      text: 'create account',
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
