import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mob_pro/moduls/user/user_preferences.dart';
import '../../../../shared/widget/backgroundimage.dart';
import '../2_login/login_screen.dart';
import '../layot/layot.dart';
import '../support.dart';
import 'accountmanagement.dart';
import 'favphys.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({Key? key}) : super(key: key);

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  var name = TextEditingController();
  var locationController = TextEditingController();
  var companynameController = TextEditingController();
  var disController = TextEditingController();

  var email = TextEditingController();
  var phone = TextEditingController();
  var pass = TextEditingController();

  File? selectimage5;

  Future<void> _pickImageFromGallery() async {
    final ImagePicker _picker = ImagePicker();
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        selectimage5 = File(pickedFile.path);
      });
    } else {
      print('No image selected.');
    }
  }

  @override
  void initState() {
    super.initState();
    imagee = '';
    FirstName = '';
    LastName = '';
    emaill = '';
    phonee = '';
    getUserIdExample();
  }

  late String FirstName;
  late String LastName;
  late String emaill;
  late String phonee;
  late String imagee;

  Future<void> getUserIdExample() async {
    String? firstName = await UserPreferences.getFirstName();
    String? image = await UserPreferences.getImage();
    String? lastname = await UserPreferences.getLastName();
    String? email = await UserPreferences.getEmail();
    String? phone = await UserPreferences.getPhone();

    setState(() {
      FirstName = firstName!;
      LastName = lastname!;
      phonee = phone!;
      emaill = email!;
      imagee = image!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(
          context,
          MaterialPageRoute(
            builder: (context) => const layot(),
          ),
        );
        return true;
      },
      child: Stack(children: [
        const backgroundimage(),
        Scaffold(
          backgroundColor: Colors.transparent,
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
                            stops: const [0.05, 0.15],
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
                                      width: 100,
                                      height: 100,
                                      child: SizedBox(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                          child: imagee.isNotEmpty
                                              ? Image.asset(
                                                  'ProjectFina1l2/storage/app/$imagee',
                                                  fit: BoxFit.fill,
                                                  errorBuilder: (context, error,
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
                            const Spacer(),
                            Row(
                              children: [
                                Text(
                                  '\t$FirstName $LastName',
                                  style: const TextStyle(
                                      fontSize: 25, color: Colors.tealAccent),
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
                            leading: const Icon(Icons.favorite_border_outlined),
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
                  const Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        stops: const [0.0, 0.0],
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
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Center(
                      child: SizedBox(
                        height: 175,
                        width: 175,
                        child: GestureDetector(
                            onTap: () {
                              showDialog<void>(
                                context: context,
                                builder: (BuildContext dialogContext) {
                                  return AlertDialog(
                                    backgroundColor: Colors.transparent,
                                    content: SizedBox(
                                      height: 300,
                                      width: double.infinity,
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                        child: imagee.isNotEmpty
                                            ? Image.asset(
                                                'ProjectFina1l2/storage/app/$imagee',
                                                fit: BoxFit.fill,
                                                width: 170,
                                                height: 170,
                                                errorBuilder: (context, error,
                                                        stackTrace) =>
                                                    Container(
                                                  width: 100,
                                                  height: 100,
                                                  color: Colors.white70
                                                      .withOpacity(0.7),
                                                  child: const Icon(
                                                    Icons.person,
                                                    size: 100,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              )
                                            : Container(
                                                width: 100,
                                                height: 110,
                                                color: Colors.white70
                                                    .withOpacity(0.7),
                                                child: const Icon(
                                                  Icons.person,
                                                  size: 100,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(20.0),
                                  child: imagee.isNotEmpty
                                      ? Image.asset(
                                          'ProjectFina1l2/storage/app/$imagee',
                                          fit: BoxFit.fill,
                                          width: 170,
                                          height: 170,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Container(
                                            width: 100,
                                            height: 100,
                                            color:
                                                Colors.white70.withOpacity(0.7),
                                            child: const Icon(
                                              Icons.person,
                                              size: 100,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        )
                                      : Container(
                                          width: 175,
                                          height: 175,
                                          color:
                                              Colors.white70.withOpacity(0.7),
                                          child: const Icon(
                                            Icons.person,
                                            size: 100,
                                            color: Colors.grey,
                                          ),
                                        ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      size: 30,
                                      color: Colors.blueGrey,
                                    ),
                                    onPressed: () async {
                                      await _pickImageFromGallery();
                                    },
                                  ),
                                ),
                              ],
                            )),
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Text('User name',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white70,
                      )),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  width: double.infinity,
                  height: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white54.withOpacity(0.6),
                  ),
                  child: Row(
                    children: [
                      Text(
                        '\t\t$FirstName $LastName',
                        style: const TextStyle(
                            fontSize: 15,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            color: Colors.blueGrey),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const FaIcon(
                          FontAwesomeIcons.edit,
                          color: Colors.blueGrey,
                          size: 18,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Text('Email address',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.bold,
                        color: Colors.white70,
                      )),
                ),
                const SizedBox(
                  height: 8,
                ),
                Container(
                  width: double.infinity,
                  height: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white54.withOpacity(0.6),
                  ),
                  child: Row(
                    children: [
                      Text(
                        '\t\t$emaill',
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            color: Colors.blueGrey),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const FaIcon(
                          FontAwesomeIcons.edit,
                          color: Colors.blueGrey,
                          size: 18,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Text('Phone number',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.bold,
                        color: Colors.white70,
                      )),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  width: double.infinity,
                  height: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white54.withOpacity(0.6),
                  ),
                  child: Row(
                    children: [
                      Text(
                        '\t\t$phonee',
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            color: Colors.blueGrey),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const FaIcon(
                          FontAwesomeIcons.edit,
                          color: Colors.blueGrey,
                          size: 18,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                // const SizedBox(
                //   height: 5,
                // ),
                // const Padding(
                //   padding: EdgeInsets.only(left: 8),
                //   child: Text('Your Password',
                //       textAlign: TextAlign.start,
                //       style: TextStyle(
                //         overflow: TextOverflow.ellipsis,
                //         fontWeight: FontWeight.bold,
                //         color: Colors.white70,
                //       )),
                // ),
                // const SizedBox(
                //   height: 8,
                // ),
                // Container(
                //   width: double.infinity,
                //   height: 45,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(20),
                //     color: Colors.white54.withOpacity(0.6),
                //   ),
                //   child: Row(
                //     children: [
                //       Text(
                //         '\t\tPassword is Protected',
                //         style: TextStyle(
                //           fontSize: 15,
                //           fontWeight: FontWeight.bold,
                //           fontStyle: FontStyle.italic,
                //           color: Colors.blueGrey,
                //         ),
                //       ),
                //       Spacer(), // عنصر التباعد المرن
                //       IconButton(
                //         icon: const FaIcon(
                //           FontAwesomeIcons.edit,
                //           color: Colors.blueGrey,
                //           size: 18,
                //         ),
                //         onPressed: () {
                //           // الكود الخاص بك هنا
                //         },
                //       ),
                //     ],
                //   ),
                //)
              ],
            ),
          ),
          // floatingActionButton: Visibility(
          //   child: Positioned(
          //     left: 342,
          //     bottom: 15,
          //     child: FloatingActionButton(
          //       onPressed: () {},
          //       backgroundColor:
          //           const Color.fromARGB(255, 100, 78, 200).withOpacity(0.6),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(20),
          //       ),
          //       child: const Icon(Icons.edit),
          //     ),
          //   ),
          // ),
        ),
      ]),
    );
  }
}
