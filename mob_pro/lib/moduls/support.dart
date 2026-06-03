import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:mob_pro/moduls/user/accountmanagement.dart';
import 'package:mob_pro/moduls/user/edit%20profile.dart';
import 'package:mob_pro/moduls/user/favphys.dart';
import 'package:mob_pro/moduls/user/user_preferences.dart';
import '../shared/components/component.dart';
import '../shared/widget/backgroundimage.dart';
import '2_login/login_screen.dart';
import 'layot/layot.dart';

class Support extends StatefulWidget {
  const Support({Key? key}) : super(key: key);

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> {
  var feedController = TextEditingController();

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
            body: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(children: [
                  GestureDetector(
                      child: Container(
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white54.withOpacity(0.6),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.only(
                            left: 8.0,
                            right: 8,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Feedback',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      onTap: () {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                  backgroundColor:
                                      const Color.fromARGB(255, 183, 217, 245)
                                          .withOpacity(0.9),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        const text =
                                            'Your feedback has been send';
                                        const snackBar = SnackBar(
                                          backgroundColor: Colors.white54,
                                          content: Text(
                                            text,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                        );
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(snackBar);
                                        Navigator.pop(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const Support(),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        "Send",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 15.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ),
                                  ],
                                  title: const Text(
                                    "Write your feedback",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  content: defultformfield(
                                    controller: feedController,
                                    type: TextInputType.name,
                                  ));
                            });
                      }),
                  const SizedBox(
                    height: 15,
                  ),
                  GestureDetector(
                      child: Container(
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white54.withOpacity(0.6),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.only(
                            left: 8.0,
                            right: 8,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Rate the app",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      onTap: () {
                        showDialog<void>(
                          context: context,
                          barrierDismissible: true,
                          builder: (BuildContext dialogContext) {
                            return Center(
                              child: SingleChildScrollView(
                                child: AlertDialog(
                                    backgroundColor:
                                        const Color.fromARGB(255, 183, 217, 245)
                                            .withOpacity(0.9),
                                    actions: [
                                      TextButton(
                                          onPressed: () {
                                            const text =
                                                'Thank you for rating this app ';
                                            const snackBar = SnackBar(
                                              backgroundColor: Colors.white54,
                                              content: Text(
                                                text,
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle: FontStyle.italic,
                                                ),
                                              ),
                                            );
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(snackBar);
                                            Navigator.pop(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const Support(),
                                              ),
                                            );
                                          },
                                          child: const Text("Yes",
                                              style: TextStyle(
                                                  color: Colors.blue))),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: const Text("No",
                                            style:
                                                TextStyle(color: Colors.blue)),
                                      ),
                                    ],
                                    title: const Text("Rate This App",
                                        style: TextStyle(
                                            fontSize: 17,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold)),
                                    content: Column(children: [
                                      const Text(
                                        "Do you like this app? Please leave a rating",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 17.0,
                                          fontWeight: FontWeight.normal,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      RatingBar.builder(
                                        itemCount: 5,
                                        initialRating: 0,
                                        minRating: 0,
                                        allowHalfRating: true,
                                        direction: Axis.horizontal,
                                        itemPadding: const EdgeInsets.symmetric(
                                            horizontal: 5),
                                        itemBuilder: (context, index) =>
                                            const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 25,
                                        ),
                                        onRatingUpdate: (value) {
                                          // ignore: avoid_print
                                          print(value);
                                        },
                                      ),
                                    ])),
                              ),
                            );
                          },
                        );
                      }),
                ])))
      ]),
    );
  }
}
