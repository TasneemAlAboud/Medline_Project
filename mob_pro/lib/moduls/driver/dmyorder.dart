// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/material.dart';

import '../../shared/widget/backgroundimage.dart';
import '../2_login/login_screen.dart';
import '../user/user_preferences.dart';
import 'daccountmanagement.dart';
import 'dorderacc.dart';
import 'dorderoni.dart';
import 'dprofile.dart';
import 'dsupport.dart';

class dmyorder extends StatefulWidget {
  const dmyorder({super.key});

  @override
  State<dmyorder> createState() => _dmyorder();
}

class _dmyorder extends State<dmyorder> {
  int currentindex = 1;
  List<Widget> screens = [
    const dorderacc(),
    const dOrderoni(),
  ];

  @override
  void initState() {
    super.initState();
    imagee = '';
    DrName = '';
    getUserIdExample();
  }

  late String DrName;
  late String imagee;

  Future<void> getUserIdExample() async {
    String? drname = await UserPreferences.getDrName();
    String? image = await UserPreferences.getImage();

    setState(() {
      DrName = drname!;
      imagee = image!;
    });
  }

  DateTime? lastPressed; // متغير لتخزين وقت الضغط الأخير
  final int exitThreshold = 2; // عدد الثواني المسموح بها بين النقرات

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        DateTime now = DateTime.now();
        if (lastPressed == null ||
            now.difference(lastPressed!) > Duration(seconds: exitThreshold)) {
          lastPressed = now;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Color.fromARGB(255, 2, 78, 197).withOpacity(0.5),
              content: Text('Press back again to exit'),
              duration: Duration(seconds: exitThreshold),
            ),
          );

          return false; // لا تغلق التطبيق عند الضغط الأول
        }
        return true; // أغلق التطبيق عند الضغط الثاني
      },
      child: Stack(
        children: [
          const backgroundimage(),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.transparent,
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
                              const Spacer(),
                              Row(
                                children: [
                                  Text(
                                    '\t$DrName',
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
                                    builder: (context) => const dEditprofile(),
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
                                    builder: (context) => const dSupport(),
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
                                    builder: (context) => const dAccountmange(),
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
            body: SafeArea(
              child: Column(
                children: [
                  Container(
                    color: const Color.fromARGB(255, 167, 203, 232)
                        .withOpacity(0.4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        TextButton(
                            onPressed: () {
                              setState(() {
                                currentindex = 0;
                              });
                            },
                            child: Text(
                              'Accept',
                              style: TextStyle(
                                  color: currentindex == 0
                                      ? Colors.green
                                      : Colors.black,
                                  fontSize: 18),
                            )),
                        TextButton(
                            onPressed: () {
                              setState(() {
                                currentindex = 1;
                              });
                            },
                            child: Text(
                              'Ongoing',
                              style: TextStyle(
                                  color: currentindex == 1
                                      ? Colors.lightBlue
                                      : Colors.black,
                                  fontSize: 18),
                            )),
                      ],
                    ),
                  ),
                  Expanded(
                    child: IndexedStack(
                      index: currentindex,
                      children: screens,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
