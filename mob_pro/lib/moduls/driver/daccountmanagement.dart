import 'package:flutter/material.dart';
import '../../../shared/widget/backgroundimage.dart';
import '../2_login/login_screen.dart';
import '../user/user_preferences.dart';
import 'dmyorder.dart';
import 'dprofile.dart';
import 'dsupport.dart';

class dAccountmange extends StatefulWidget {
  const dAccountmange({Key? key}) : super(key: key);

  @override
  State<dAccountmange> createState() => _dAccountmangeState();
}

class _dAccountmangeState extends State<dAccountmange> {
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

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(
          context,
          MaterialPageRoute(
            builder: (context) => const dmyorder(),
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
                        const dmyorder(), // افترض أن Home معرف سابقًا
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
          body: SingleChildScrollView(
            child: Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 30,
                  right: 30,
                  top: 20,
                  bottom: 20,
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.red.withOpacity(0.5),
                        ),
                        child: MaterialButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const Loginscreen(),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        "Yes",
                                        style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 79, 182),
                                          fontSize: 15.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text(
                                        "No",
                                        style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 10, 79, 182),
                                          fontSize: 15.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ),
                                  ],
                                  title: const Text(
                                    "Delete account",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  content: const Text(
                                    "Are you sure you need delete your account?",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: const Text(
                            'Delete account',
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 17.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text(
                        '''This will remove all stored data such as your personal details. Please bear in mind this can't be undone.''',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.5),
                      ),
                    ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
