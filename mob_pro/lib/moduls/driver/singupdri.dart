// ignore_for_file: avoid_print
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../constant.dart';
import '../../shared/components/component.dart';
import '../../shared/widget/backgroundimage.dart';
import '../1_welcome/welcomescreen.dart';
import '../2_login/login_screen.dart';

class Signupdri extends StatefulWidget {
  const Signupdri({super.key});

  @override
  State<Signupdri> createState() => _SignupdriscreenState();
}

class _SignupdriscreenState extends State<Signupdri> {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var phoneController = TextEditingController();
  var goverController = TextEditingController();
  var areaController = TextEditingController();
  var strController = TextEditingController();

  bool ispassword = true;

  var formkey = GlobalKey<FormState>();

  bool ispassword1 = true;
  bool ispassword2 = true;

  String? valuechoose;
  String? selectedOption;
  String? selectedOption1;

  File? selectimage;
  File? selectimagecv;
  File? selectcv;

  Future _pickImageFromGallery() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      selectimage = File(returnedImage!.path);
    });
  }

  Future _pickImageFromGallerycv() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      selectimagecv = File(returnedImage!.path);
    });
  }

  Future<void> _pickPDF() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      final path = result.files.single.path!;
      setState(() {
        selectcv = File(path);
      });
    } else {
      // User canceled file picker
      print('No PDF selected');
      return;
    }
  }

  Future<void> sinupd(
      String name,
      String email,
      String password,
      String phone,
      String trans,
      File? image,
      File? cv,
      String gover,
      String area,
      String str) async {
    try {
      var headers = {'Accept': 'application/json'};
      var request =
          http.MultipartRequest('POST', Uri.parse('$url/requestJoinDriver'));
      request.fields.addAll({
        'email': email,
        'password': password,
        'transport': trans,
        'DrName': name,
        'DrPhone': phone,
        'Governorate_name': gover,
        'Area_name': area,
        'street_name': str
      });
      request.files
          .add(await http.MultipartFile.fromPath('cv', selectimagecv!.path));
      request.files
          .add(await http.MultipartFile.fromPath('image', selectimage!.path));
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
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
                title: const Text(
                  'Your Registration was Successful :',
                  style: TextStyle(color: Colors.black),
                ),
                content: const Text(
                  'We will contact you later..\nPlease check your email and phone regularly ',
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
        print('Request failed with status: ${response.statusCode}');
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
                'Error',
                style: TextStyle(color: Colors.black),
              ),
              content: const Text(
                'An error occurred. Please try again later.',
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
    return Stack(children: [
      const backgroundimage(),
      Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(
                context,
                MaterialPageRoute(
                  builder: (context) => const Welcomscreen(),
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
            'Submit For a Job Now ... ',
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
                  const Text(
                    'We Will Be Very Happy to Have You Join Us',
                    style: TextStyle(
                      color: Colors.teal,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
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
                                  Icons.person,
                                  color: Colors.blueGrey,
                                  size: 175,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  defultformfield(
                    controller: nameController,
                    type: TextInputType.name,
                    label: 'your name',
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
                    ispassword: ispassword,
                    // hint: '1223gghj',
                    prefix: (Icons.lock),
                    suffix:
                        ispassword ? Icons.visibility_off : Icons.visibility,
                    function: () {
                      setState(() {
                        ispassword = !ispassword;
                      });
                    },
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      height: 50, // Adjust the height as needed
                      width: MediaQuery.of(context)
                          .size
                          .width, // Set width to match the screen width
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          late String transportationOption;
                          late IconData icon;
// Default button color

                          switch (index) {
                            case 0:
                              transportationOption = 'Walk';
                              icon = Icons.directions_walk;
                              break;
                            case 1:
                              transportationOption = 'Bike';
                              icon = Icons.directions_bike;
                              break;
                            case 2:
                              transportationOption = 'Car';
                              icon = Icons.directions_car;
                              break;
                          }

                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () {
                                // Update the selected option and button color
                                setState(() {
                                  selectedOption = transportationOption;

// Change button color to green
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor:
                                    MaterialStateProperty.resolveWith<Color>(
                                        (states) {
                                  return selectedOption == transportationOption
                                      ? Colors.green
                                      : Colors.yellow;
                                }),
                              ),
                              child: Row(
                                children: [
                                  Icon(icon),
                                  SizedBox(width: 8),
                                  Text(transportationOption),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      height: 50,
                      // Adjust the height as needed
                      width: MediaQuery.of(context)
                          .size
                          .width, // Set width to match the screen width
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          late String transportationOption;
                          late IconData icon;

                          switch (index) {
                            case 0:
                              transportationOption = 'Morn';
                              icon = Icons.sunny;
                              break;
                            case 1:
                              transportationOption = 'Even';
                              icon = Icons.cloud_outlined;
                              break;
                            case 2:
                              transportationOption = 'Night';
                              icon = Icons.dark_mode;
                              break;
                          }

                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () {
                                // Update the selected option and button color
                                setState(() {
                                  selectedOption1 = transportationOption;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor:
                                    MaterialStateProperty.resolveWith<Color>(
                                        (states) {
                                  // Return green color if this button is selected, otherwise return default color
                                  return selectedOption1 == transportationOption
                                      ? Colors.lightBlueAccent
                                      : Colors.white;
                                }),
                              ),
                              child: Row(
                                children: [
                                  Icon(icon),
                                  SizedBox(width: 8),
                                  Text(transportationOption),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  defultformfield(
                    controller: goverController,
                    type: TextInputType.name,
                    label: 'Governorate Name',
                    hint: 'Governorate Name',
                    validate: (String? value) {
                      if (value!.isEmpty) {
                        return 'Governorate Name must not be empty';
                      }
                      return null;
                    },
                    prefix: Icons.location_city_outlined,
                  ),
                  const SizedBox(height: 5),
                  defultformfield(
                    controller: areaController,
                    type: TextInputType.text,
                    label: 'Area Name',
                    hint: 'Area Name',
                    validate: (String? value) {
                      if (value!.isEmpty) {
                        return 'Area Name must not be empty';
                      }
                      return null;
                    },
                    prefix: Icons.area_chart_outlined,
                  ),
                  const SizedBox(height: 5),
                  defultformfield(
                    controller: strController,
                    type: TextInputType.text,
                    label: 'Street Name',
                    hint: 'Street Name',
                    validate: (String? value) {
                      if (value!.isEmpty) {
                        return 'Street Name must not be empty';
                      }
                      return null;
                    },
                    prefix: Icons.streetview,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: [
                              0.1,
                              0.4,
                            ],
                            colors: [
                              Colors.white.withOpacity(0.5),
                              Color.fromARGB(255, 2, 178, 197).withOpacity(0.5),
                            ])),
                    width: double.infinity,
                    height: 50,
                    child: TextButton(
                      onPressed: () {
                        _pickImageFromGallerycv();
                      },
                      child: const Text(
                        'Select Your CV',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  selectimagecv != null
                      ? const Text('Selected PDF: Done ',
                          style: TextStyle(color: Colors.red))
                      : selectimagecv == null
                          ? const Text('Selecte PDF',
                              style: TextStyle(color: Colors.red))
                          : const SizedBox(
                              height: 10,
                            ),
                  defaultbutton(
                    function: () async {
                      if (formkey.currentState!.validate()) {
                        selectimage!;
                        print(nameController.text);
                        print(phoneController.text);
                        print(emailController.text);
                        print(passwordController.text);
                        print(goverController.text);
                        print(areaController.text);
                        print(strController);
                        selectimagecv!;
                      } else {}
                      await sinupd(
                          nameController.text,
                          emailController.text,
                          passwordController.text,
                          phoneController.text,
                          selectedOption!,
                          selectimage!,
                          selectimagecv!,
                          goverController.text,
                          areaController.text,
                          strController.text);
                    },
                    text: 'Join US',
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
