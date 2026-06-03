import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;

import '../../constant.dart';
import '../../models/pharmacy/rpharmacymodel.dart';
import '../../models/pharmacy/spharmacymodel.dart';
import 'pharmaa.dart';
import 'user_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  void _autoScroll(bool isScrolling) {
    if (isScrolling) {
      isScrolling = false;
      Future.delayed(const Duration(seconds: 2), () {
        _scrollController
            .animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(seconds: 10),
          curve: Curves.linear,
        )
            .then((_) {
          Future.delayed(const Duration(seconds: 2), () {
            _scrollController
                .animateTo(
              0,
              duration: const Duration(seconds: 10),
              curve: Curves.linear,
            )
                .then((_) {
              _autoScroll(true);
            });
          });
        });
      });
    }
  }

  late Future<List<rpharmacymodel>> fetchr;

  late Future<List<rpharmacymodel>> fetcha;

  late ScrollController _scrollController;

  bool isScrolling = false;

  bool Searching = false;

  bool isSearching = false;

  bool ontap = false;

  late TextEditingController searchController;

  late String hintText;

  late Future<List<spharmacymodel>> fetchs;

  Future<void> _refreshData() async {
    setState(() {
      fetchr = getphyr();
      fetcha = getphya();
    });
  }

  @override
  void initState() {
    super.initState();
    fetchr = getphyr();
    fetcha = getphya();
    fetchs = search('');
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _autoScroll(isScrolling);
    });
    LikedPharmacies.instance.loadLikedPharmacies().then((_) {
      setState(() {}); // Refresh UI after loading data
    });
    searchController = TextEditingController();
    hintText = 'Search Name ...';
    isSearching = false;
    Searching = false;
    ontap = false;
    _autoScroll(true);
  }

  Future<List<spharmacymodel>> search(String query) async {
    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request =
        http.MultipartRequest('POST', Uri.parse('$url/searchByNamepharma'));
    request.fields.addAll({'PhName': query});

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    var responseBody = await response.stream.bytesToString();

    var jsonResponse = jsonDecode(responseBody);

    var data = jsonResponse['data'] as List;
    return data
        .whereType<Map<String, dynamic>>()
        .map((item) => spharmacymodel.fromJson(item))
        .toList();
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
      setState(() {
        LikedPharmacies.instance.removePharmacy(pharmacyId);
      });
    } else {}
  }

  Future<void> addfav(String pharmacyId) async {
    String? token = await UserPreferences.getToken();
    var headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token'
    };
    var request =
        http.Request('POST', Uri.parse('$url/addFavoret/$pharmacyId'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      setState(() {
        LikedPharmacies.instance.addPharmacy(pharmacyId);
      });
    } else {}
  }

  Future<List<rpharmacymodel>> getphyr() async {
    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request = http.Request('GET', Uri.parse('$url/showfavoretbyUserAdmin'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    var responseBody = await response.stream.bytesToString();

    var data = jsonDecode(responseBody);

    var messages = data['message'] as List;
    return messages
        .whereType<Map<String, dynamic>>()
        .map((item) => rpharmacymodel.fromJson(item))
        .toList();
  }

  Future<List<rpharmacymodel>> getphya() async {
    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request = http.Request('GET', Uri.parse('$url/showpharmawithaddress'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    var responseBody = await response.stream.bytesToString();

    var jsonResponse = jsonDecode(responseBody);

    var data = jsonResponse['message'] as List;
    return data
        .whereType<Map<String, dynamic>>()
        .map((item) => rpharmacymodel.fromJson(item))
        .toList();
  }

  Widget _buildTop3Item(rpharmacymodel to, BuildContext context) {
    return GestureDetector(
      key: UniqueKey(),
      onTap: () {
        _autoScroll(true);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Pharma(to),
          ),
        );
      },
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(25.0),
                child: Container(
                  color: Colors.white,
                  width: 400,
                  height: 200,
                ),
              ),
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.grey,
                      width: 0, // سماكة الحواف
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  height: 115,
                  width: 400,
                  child: to.image.isNotEmpty
                      ? Image.asset(
                          'ProjectFina1l2/storage/app/${to.image}',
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
                left: 5,
                top: 0,
                child: FractionalTranslation(
                  translation: const Offset(0.08, 2),
                  child: RichText(
                    text: TextSpan(
                      text: to.PhName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      children: <TextSpan>[
                        const TextSpan(text: '\n'),
                        TextSpan(
                          text: '\t${to.PhPhone}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.brown,
                            fontWeight: FontWeight.normal,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const TextSpan(text: '\n'),
                        TextSpan(
                          text:
                              '\t${to.Governorate_name}\t${to.Area_name}\t${to.street_name}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.brown,
                            fontWeight: FontWeight.normal,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 90,
                right: 25,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.transparent,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: ClipOval(
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(
                            'images/icon3.jpg',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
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
                        borderRadius: BorderRadius.circular(20.0),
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
                        Text(
                          '${ph.Governorate_name}\t${ph.Area_name}\t${ph.street_name}',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 18,
                          ),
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
                    setState(() {
                      if (LikedPharmacies.instance.isLiked(ph.id)) {
                        LikedPharmacies.instance.removePharmacy(ph.id);
                        deletfav(ph
                            .id); // Call async function without await inside setState
                      } else {
                        LikedPharmacies.instance.addPharmacy(ph.id);
                        addfav(ph
                            .id); // Call async function without await inside setState
                      }
                    });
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

  Widget _buildRecentlyAddedItemS(spharmacymodel ph, BuildContext context) {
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
                    //const SizedBox(height: 15),
                    // Row(
                    //   children: [
                    //     const FaIcon(
                    //       FontAwesomeIcons.map,
                    //       size: 15,
                    //     ),
                    //     const SizedBox(width: 8),
                    //     Text(
                    //       '${ph.Governorate_name}\t${ph.Area_name}\t${ph.street_name}',
                    //       overflow: TextOverflow.ellipsis,
                    //       maxLines: 2,
                    //       style: const TextStyle(
                    //         color: Colors.deepPurple,
                    //         fontSize: 18,
                    //       ),
                    //     ),
                    //   ],
                    // ),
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
                    setState(() {
                      if (LikedPharmacies.instance.isLiked(ph.id)) {
                        LikedPharmacies.instance.removePharmacy(ph.id);
                        deletfav(ph
                            .id); // Call async function without await inside setState
                      } else {
                        LikedPharmacies.instance.addPharmacy(ph.id);
                        addfav(ph
                            .id); // Call async function without await inside setState
                      }
                    });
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

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(5),
            child: RefreshIndicator(
              onRefresh: _refreshData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 48,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(15),
                        ),
                        child: TextFormField(
                          controller: searchController,
                          keyboardType: TextInputType.text,
                          cursorColor: Colors.black,
                          onTap: () {
                            setState(() {
                              isSearching = searchController.text.isNotEmpty;
                              ontap = false;
                            });
                          },
                          onChanged: (text) async {
                            setState(() {
                              isSearching = text.isNotEmpty;
                              if (text.isNotEmpty) {
                                fetchs = search(text);
                              } else {
                                fetchs = Future.value([]);
                              }
                              ontap = true;
                            });
                          },
                          style: const TextStyle(
                            color: Colors.black87,
                          ),
                          decoration: InputDecoration(
                            fillColor: Colors.white54,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25.7),
                              borderSide: const BorderSide(
                                width: 0.0,
                                style: BorderStyle.none,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25.7),
                              borderSide: const BorderSide(
                                width: 0.0,
                                style: BorderStyle.none,
                              ),
                            ),
                            contentPadding: const EdgeInsets.fromLTRB(
                                10.0, 10.0, 10.0, 0.0),
                            hintText: hintText,
                            hintStyle: const TextStyle(
                              fontSize: 15,
                              color: Colors.black45,
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              size: 28,
                              color: Color.fromARGB(255, 31, 116, 185),
                            ),
                            filled: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    if (!isSearching) ...[
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(200, 2, 78, 100),
                                    blurRadius: 15,
                                    spreadRadius: 0,
                                    offset: Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: const Text(
                                'Recommended Pharmacy',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 13),
                            Container(
                              decoration: const BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(200, 2, 78, 100),
                                    blurRadius: 15,
                                    spreadRadius: 5,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.health_and_safety_outlined,
                                color: Colors.white70,
                                size: 17,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 200,
                        child: FutureBuilder<List<rpharmacymodel>>(
                          future: fetchr,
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

                                  return ListView.separated(
                                    controller: _scrollController,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) =>
                                        _buildTop3Item(
                                            listinfoph[index], context),
                                    separatorBuilder: (context, index) =>
                                        const SizedBox(width: 5),
                                    itemCount: listinfoph.length,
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
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(0),
                            decoration: const BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Color.fromARGB(200, 2, 78, 100),
                                  blurRadius: 15,
                                  spreadRadius: 0,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            child: const Text(
                              'Recently Added',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 13),
                          Container(
                            padding: const EdgeInsets.all(0),
                            decoration: const BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Color.fromARGB(200, 2, 78, 100),
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.update,
                              color: Colors.white70,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 5,
                      ),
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
                    const SizedBox(height: 10),
                    if (!Searching && ontap)
                      FutureBuilder<List<spharmacymodel>>(
                        future: fetchs,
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
                                List<spharmacymodel> listinfoph =
                                    snapshot.data!;

                                if (listinfoph.isEmpty) {
                                  return const Center(
                                      child: Text('No data available'));
                                }

                                return Wrap(
                                  runSpacing: 5,
                                  children: List.generate(
                                    listinfoph.length,
                                    (index) => _buildRecentlyAddedItemS(
                                        listinfoph[index], context),
                                  ),
                                );
                              } else {
                                return const Center(child: Text(''));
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
        ),
      ],
    );
  }
}
