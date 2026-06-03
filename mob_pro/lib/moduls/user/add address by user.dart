import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mob_pro/moduls/user/user_preferences.dart';
import '../../constant.dart';
import '../../shared/components/component.dart';
import '../../shared/widget/backgroundimage.dart';
import '../2_login/login_screen.dart';
import '../layot/layot.dart';
import '../support.dart';
import 'accountmanagement.dart';
import 'edit profile.dart';
import 'favphys.dart';

class address extends StatefulWidget {
  final int idbill;

  address(this.idbill, {super.key});

  @override
  State<address> createState() => _addressState();
}

class _addressState extends State<address> {
  var Governorate_name = TextEditingController();

  var area_name = TextEditingController();

  var street_name = TextEditingController();

  var formkey = GlobalKey<FormState>();

  Future<void> addaddress(String capital, String area, String street) async {
    if (capital.isEmpty || area.isEmpty || street.isEmpty) {
      // Handle case where fields are empty
      return;
    }

    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$url/addAddressBillUser/${widget.idbill}'),
    );
    request.fields.addAll({
      'street_name': street,
      'Area_name': area,
      'Governorate_name': capital,
    });
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      print(await response.stream.bytesToString());
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const layot(),
          ));
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<void> getTokenExample() async {
    String? userId = await UserPreferences.getToken();
    print('User ID: $userId');
  }

  @override
  void initState() {
    super.initState();
    imagee = '';
    FirstName = '';
    getUserIdExample();
  }

  late String FirstName;
  late String imagee;

  bool _isChecked1 = false;
  bool _isChecked2 = false;
  bool _isChecked3 = false;

  Future<void> getUserIdExample() async {
    String? firstName = await UserPreferences.getFirstName();
    String? image = await UserPreferences.getImage();

    setState(() {
      FirstName = firstName!;
      imagee = image!;
    });
  }

  @override
  Widget build(BuildContext context) {
    getTokenExample();
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pop(true);
        return true;
      },
      child: Stack(
        children: [
          const backgroundimage(),
          Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {
                  // معالجة الضغط على زر الرجوع في التطبيق
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const layot(), // افترض أن Home معرف سابقًا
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
              automaticallyImplyLeading: false,
              title: const Center(
                child: Text(
                  'Gopharma',
                  style: TextStyle(
                    height: 3,
                    color: Colors.white70,
                    fontSize: 25.0,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    letterSpacing: 1,
                    fontFamily: 'Courgette',
                  ),
                ),
              ),
            ),
            endDrawer: SizedBox(
              width: 245,
              height: double.infinity, // لجعل الارتفاع ملائم لأي شاشة
              child: Drawer(
                child: Column(
                  children: [
                    Container(
                      height: 225,
                      child: SizedBox(
                        child: DrawerHeader(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              stops: [0.05, 0.15],
                              colors: [
                                Colors.white.withOpacity(0.5),
                                const Color.fromARGB(200, 2, 78, 100)
                                    .withOpacity(0.5),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        width: 95,
                                        height: 95,
                                        child: SizedBox(
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            child: imagee.isNotEmpty
                                                ? Image.asset(
                                                    'ProjectFina1l2/storage/app/${imagee}',
                                                    fit: BoxFit.fill,
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Container(
                                                      color: Colors.white70
                                                          .withOpacity(0.5),
                                                      child: const Icon(
                                                        Icons
                                                            .photo_camera_back_outlined,
                                                        size: 50,
                                                        color: Colors.grey,
                                                      ),
                                                    ),
                                                  )
                                                : Container(
                                                    color: Colors.white70
                                                        .withOpacity(0.5),
                                                    child: const Icon(
                                                      Icons
                                                          .photo_camera_back_outlined,
                                                      size: 50,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  Text(
                                    '\t$FirstName',
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 360,
                      child: Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          children: [
                            ListTile(
                              leading: const Icon(Icons.account_circle),
                              title: const Text('Profile'),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Editprofile(),
                                  ),
                                );
                              },
                            ),
                            ListTile(
                              leading:
                                  const Icon(Icons.favorite_border_outlined),
                              title: const Text(
                                'My Favorite',
                                style: TextStyle(fontSize: 15),
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const favphys(),
                                  ),
                                );
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.verified_user_outlined),
                              title: const Text('Support'),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Support(),
                                  ),
                                );
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.settings_outlined),
                              title: const Text('Setting'),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Accountmange(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(), // يضيف فراغًا مرنًا
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          stops: [0.0, 0.0],
                          colors: [
                            Colors.white.withOpacity(0.5),
                            const Color.fromARGB(200, 2, 78, 100)
                                .withOpacity(0.5),
                          ],
                        ),
                      ),
                      width: 245,
                      height: 60,
                      child: MaterialButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Loginscreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Log Out',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              child: Expanded(
                child: Form(
                  key: formkey,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        defultformfield(
                          controller: Governorate_name,
                          type: TextInputType.name,
                          label: 'Governorate Name',
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return 'Governorate Name must not be empty';
                            }
                            return null;
                          },
                          prefix: Icons.location_city_outlined,
                        ),
                        const SizedBox(height: 10),
                        defultformfield(
                          controller: area_name,
                          type: TextInputType.text,
                          label: 'Area Name',
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return 'Area Name must not be empty';
                            }
                            return null;
                          },
                          prefix: Icons.area_chart_outlined,
                        ),
                        const SizedBox(height: 10),
                        defultformfield(
                          controller: street_name,
                          type: TextInputType.text,
                          label: 'Street Name',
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
                        Row(
                          children: [
                            Checkbox(
                              value: _isChecked1,
                              checkColor: Colors.white,
                              onChanged: (bool? value) {
                                setState(() {
                                  _isChecked1 = value!;
                                });
                              },
                            ),
                            // النص بجانب مربع الاختيار
                            const Text(
                              'Call me when you arrive and dont ring the bell',
                              style: TextStyle(
                                  fontSize: 15.0, color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Checkbox(
                              value: _isChecked2,
                              checkColor: Colors.white,
                              onChanged: (bool? value) {
                                setState(() {
                                  _isChecked2 = value!;
                                });
                              },
                            ),
                            // النص بجانب مربع الاختيار
                            const Text(
                              'Contact me if you do not find the medicine\nor find an alternative to it',
                              style: TextStyle(
                                  fontSize: 15.0, color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Checkbox(
                              value: _isChecked3,
                              checkColor: Colors.white,
                              onChanged: (bool? value) {
                                setState(() {
                                  _isChecked3 = value!;
                                });
                              },
                            ),
                            // النص بجانب مربع الاختيار
                            const Text(
                              'Tell me if youre going to be late',
                              style: TextStyle(
                                  fontSize: 15.0, color: Colors.white),
                            ),
                          ],
                        ),
                        const SizedBox(height: 100),
                        defaultbutton(
                          function: () async {
                            if (formkey.currentState!.validate()) {
                              await addaddress(
                                Governorate_name.text,
                                area_name.text,
                                street_name.text,
                              );
                            } else {
                              // Handle validation errors if needed
                            }
                          },
                          text: 'Order Now',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
