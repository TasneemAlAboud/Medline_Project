// ignore_for_file: unnecessary_null_comparison, sized_box_for_whitespace
import 'package:flutter/material.dart';
import '../../shared/widget/backgroundimage.dart';
import '../1_welcome/welcomescreen.dart';
import '../2_login/login_screen.dart';
import '../support.dart';
import '../user/accountmanagement.dart';
import '../user/edit profile.dart';
import '../user/favphys.dart';
import '../user/home.dart';
import '../user/myorders.dart';
import '../user/user_preferences.dart';

class layot extends StatefulWidget {
  const layot({super.key});

  @override
  State<layot> createState() => _LayotState();
}

class _LayotState extends State<layot> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int currentIndex = 0;
  final List<Widget> screens = [
    const Home(),
    const myorder(),
  ];

  @override
  void initState() {
    super.initState();
    imagee = '';
    FirstName = '';
    LastName = '';
    getUserIdExample();
  }

  late String FirstName;
  late String LastName;
  late String imagee;

  Future<void> getUserIdExample() async {
    String? firstName = await UserPreferences.getFirstName();
    String? lastName = await UserPreferences.getLastName();
    String? image = await UserPreferences.getImage();

    setState(() {
      FirstName = firstName!;
      LastName = lastName!;
      imagee = image!;
    });
  }

  DateTime? lastPressed;
  final int exitThreshold = 2;

  @override
  Widget build(BuildContext context) {
    getUserIdExample();

    return WillPopScope(
      onWillPop: () async {
        DateTime now = DateTime.now();
        if (lastPressed == null ||
            now.difference(lastPressed!) > Duration(seconds: exitThreshold)) {
          lastPressed = now;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor:
                  const Color.fromARGB(255, 2, 78, 197).withOpacity(0.5),
              content: const Text('Press back again to exit'),
              duration: Duration(seconds: exitThreshold),
            ),
          );

          return false;
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const Welcomscreen(),
          ),
        );
        return true;
      },
      child: Stack(
        children: [
          const backgroundimage(),
          // Assuming BackgroundImage is defined elsewhere
          Scaffold(
            backgroundColor: Colors.transparent,
            key: _scaffoldKey,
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
              height: double.infinity,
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
            body: screens[currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              elevation: null,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
              fixedColor: const Color.fromARGB(255, 38, 72, 119),
              backgroundColor:
                  const Color.fromARGB(255, 167, 203, 232).withOpacity(0.4),
              type: BottomNavigationBarType.fixed,
              currentIndex: currentIndex,
              onTap: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.home_outlined,
                    color: Colors.black,
                    size: 25,
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.my_library_add_outlined,
                    color: Colors.black,
                    size: 25,
                  ),
                  label: 'My Orders',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
