import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:mob_pro/moduls/user/user_preferences.dart';
import '../../constant.dart';
import '../../models/pharmacy/rpharmacymodel.dart';
import '../../shared/widget/backgroundimage.dart';
import '../2_login/login_screen.dart';
import '../layot/layot.dart';
import '../support.dart';
import 'accountmanagement.dart';
import 'edit profile.dart';
import 'pharmaa.dart';

class favphys extends StatefulWidget {
  const favphys({super.key});

  @override
  State<favphys> createState() => _favphys();
}

class _favphys extends State<favphys> {
  @override
  void initState() {
    super.initState();
    fetcha = getfav();
    LikedPharmacies.instance.loadLikedPharmacies().then((_) {
      setState(() {}); // Refresh UI after loading data
    });
    super.initState();
    imagee = '';
    FirstName = '';
    getUserIdExample();
  }

  late Future<List<rpharmacymodel>> fetcha;

  Future<List<rpharmacymodel>> getfav() async {
    String? token = await UserPreferences.getToken();

    var headers = {'Authorization': 'Bearer $token'};
    var request = http.Request('GET', Uri.parse('$url/showFavoritesByUser'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    var responseBody = await response.stream.bytesToString();

    var jsonResponse = jsonDecode(responseBody);

    if (jsonResponse is Map<String, dynamic> &&
        jsonResponse['message'] is List) {
      var data = jsonResponse['message'] as List;
      return data
          .whereType<Map<String, dynamic>>()
          .map((item) => rpharmacymodel.fromJson(item))
          .toList();
    }

    return [];
  }

  Future<void> deletfav(String pharmacyId) async {
    String? token = await UserPreferences.getToken();
    var headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token'
    };
    var request =
        http.Request('POST', Uri.parse('$url/deletFavoret/$pharmacyId'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 201) {
      print(await response.stream.bytesToString());
      print('EEEEEEEEEEEEEEEE Delete');
      setState(() {
        LikedPharmacies.instance.removePharmacy(pharmacyId);
      });
    } else {
      print('EEEEEEEEEEEEEEEE Delete');
      print(response.reasonPhrase);
    }
  }

  Future<void> _refreshData() async {
    setState(() {
      fetcha = getfav();
    });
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
        MaterialPageRoute(
          builder: (context) => const layot(), // افترض أن Home معرف سابقًا
        );
        // Returning false will prevent the back button from closing the app.
        return true;
      },
      child: Stack(
        children: [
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
              padding: const EdgeInsets.all(5),
              child: RefreshIndicator(
                onRefresh: _refreshData,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(0),
                            decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(0)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.lightBlueAccent,
                                  blurRadius: 25,
                                  spreadRadius: 0,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            child: const Text(
                              'Favorite Added',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 22.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Container(
                            padding: const EdgeInsets.all(0),
                            decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(0)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.lightBlueAccent,
                                  blurRadius: 20,
                                  spreadRadius: 0,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.update,
                              color: Colors.white70,
                              size: 25.0,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      FutureBuilder<List<rpharmacymodel>>(
                        future: fetcha,
                        builder: (context, snapshot) {
                          switch (snapshot.connectionState) {
                            case ConnectionState.waiting:
                              return const Center(
                                child: CircularProgressIndicator(),
                              );

                            case ConnectionState.done:
                              if (snapshot.hasError) {
                                return Center(
                                  child: Text(
                                    'An error occurred: ${snapshot.error}',
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                );
                              } else if (snapshot.hasData &&
                                  snapshot.data!.isNotEmpty) {
                                List<rpharmacymodel> listinfoph =
                                    snapshot.data!;

                                if (listinfoph.isEmpty) {
                                  return const Center(
                                      child: Text('No data available'));
                                }

                                return Wrap(
                                  runSpacing: 5,
                                  // Add spacing of 5 between items
                                  children: List.generate(
                                    listinfoph.length,
                                    (index) => _buildRecentlyAddedItem(
                                        listinfoph[index], context),
                                  ),
                                );
                              } else {
                                return const Center(
                                    child: Text('No data available'));
                              }

                            default:
                              return const Center(
                                  child: CircularProgressIndicator());
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRecentlyAddedItem(rpharmacymodel ph, BuildContext context) {
    return GestureDetector(
      child: Container(
        height: 160,
        width: 400,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white54.withOpacity(0.6),
        ),
        child: Row(
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    SizedBox(
                      height: 150,
                      width: 150,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30.0),
                        child: ph.image.isNotEmpty
                            ? Image.asset(
                                'ProjectFina1l2/storage/app/${ph.image}',
                                fit: BoxFit.fill,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                  color: Colors.white70.withOpacity(0.5),
                                  child: const Icon(
                                    Icons.photo_camera_back_outlined,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                ),
                              )
                            : Container(
                                color: Colors.white70.withOpacity(0.5),
                                child: const Icon(
                                  Icons.photo_camera_back_outlined,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ),
                    Positioned(
                      top: 100,
                      right: 0,
                      child: Align(
                        alignment: Alignment.center,
                        child: ClipOval(
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(
                            'images/pngtree-pharmacy-logo-vector-template-png-image_5230126.png',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 167,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          ph.PhName,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 12.5),
                    Row(
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.phoneVolume,
                          size: 15,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          ph.PhPhone,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.map,
                          size: 15,
                        ),
                        const SizedBox(width: 8),
                        Column(
                          children: [
                            Text(
                              ph.Area_name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(
                    LikedPharmacies.instance.isLiked(ph.id)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: LikedPharmacies.instance.isLiked(ph.id)
                        ? Colors.red
                        : null,
                    size: 25,
                  ),
                  onPressed: () async {
                    if (LikedPharmacies.instance.isLiked(ph.id)) {
                      await deletfav(
                          ph.id); // Call async function to delete favorite
                      setState(() {
                        LikedPharmacies.instance.removePharmacy(ph.id);
                      });
                    } else {
                      setState(() {
                        LikedPharmacies.instance.addPharmacy(ph.id);
                      });
                    }
                  },
                )
              ],
            ),
          ],
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Pharma(ph),
          ),
        );
      },
    );
  }
}
