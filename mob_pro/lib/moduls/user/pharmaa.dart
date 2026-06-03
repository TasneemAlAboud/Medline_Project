// ignore_for_file: must_be_immutable, non_constant_identifier_names, avoid_print
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:mob_pro/moduls/user/user_preferences.dart';
import '../../constant.dart';
import '../../models/pharmacy/Pharmamodel.dart';
import '../../shared/widget/backgroundimage.dart';
import '../2_login/login_screen.dart';
import '../layot/layot.dart';
import '../support.dart';
import 'accountmanagement.dart';
import 'add address by user.dart';
import 'edit profile.dart';
import 'favphys.dart';

class Pharma extends StatefulWidget {
  String id;
  String image;
  String PhName;
  String PhPhone;
  String Governorate_name;
  String Area_name;
  String street_name;

  Pharma(var obj, {super.key})
      : id = obj.id,
        image = obj.image,
        PhName = obj.PhName,
        PhPhone = obj.PhPhone,
        Governorate_name = obj.Governorate_name,
        Area_name = obj.Area_name,
        street_name = obj.street_name;

  @override
  State<Pharma> createState() => _PharmaState();
}

class _PharmaState extends State<Pharma> {
  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('counter', counterData.length));
  }

  late TextEditingController searchController;
  late bool showStack;
  late String hintText;
  bool showCounterControls = false;
  late int idbill;
  List<Map<String, dynamic>> counterData = [];
  List<String> confirmPharma = [];
  List<Map<String, dynamic>> confirmedData = [];
  late Future<List<Pharmamodel>> fetchpha;
  late int had;

  bool isLoading = false;
  late Future<List<Pharmamodel>> fetchs;

  bool Searching = false;

  bool isSearching = false;

  bool ontap = false;

  @override
  void initState() {
    super.initState();
    fetchpha = getphas();
    searchController = TextEditingController();
    hintText = 'Search Name ...';
    showStack = true;
    had = 0;
    idbill = 0;
    LikedPharmacies.instance.loadLikedPharmacies().then((_) {
      setState(() {}); // Refresh UI after loading data
    });

    fetchs = search('');
    isSearching = false;
    Searching = false;
    ontap = false;
    selectimage = null;
    imagee = '';
    FirstName = '';
    getUserIdExample();
  }

  Future<List<Pharmamodel>> getphas() async {
    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request = http.Request(
      'GET',
      Uri.parse('$url/showmedicinephbyid/${widget.id}'),
    );
    request.headers.addAll(headers);
    http.StreamedResponse response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var jsonResponse = jsonDecode(responseBody);
    if (jsonResponse is List) {
      for (var item in jsonResponse) {
        if (item is Map<String, dynamic>) {
          return jsonResponse
              .whereType<Map<String, dynamic>>()
              .map((item) => Pharmamodel.fromJson(item))
              .toList();
        }
      }
    }
    return [];
  }

  File? selectimage;

  Future<void> _pickImageFromGallery() async {
    final ImagePicker _picker = ImagePicker();
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        selectimage = File(pickedFile.path);
      });
    } else {
      print('No image selected.');
    }
  }

  Future<void> addrash() async {
    String? token = await UserPreferences.getToken();
    var headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
    var request =
        http.MultipartRequest('POST', Uri.parse('$url/addrequestuserrasheta'));
    request.fields.addAll({
      'bill_user_id': '$idbill',
    });
    request.files.add(await http.MultipartFile.fromPath('image_rasheta',
        selectimage!.path)); // تعديل الاسم هنا إلى image_rasheta
    request.headers.addAll(headers);

    try {
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        print(await response.stream.bytesToString());
      } else {
        print('Failed to upload rasheta: ${response.statusCode}');
      }
    } catch (e) {
      print('Error uploading rasheta: $e');
    }
  }

  Future<List<Pharmamodel>> search(String query) async {
    try {
      String? token = await UserPreferences.getToken();

      var headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token'
      };

      var request =
          http.MultipartRequest('POST', Uri.parse('$url/searchphmedicin'));
      request.fields.addAll({
        'name': query,
        'id_pharma': widget.id.toString(),
      });
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();

        var jsonResponse = jsonDecode(responseBody);

        if (jsonResponse is List) {
          print('Done search');
          return jsonResponse
              .map((item) => Pharmamodel.fromJson(item))
              .toList();
        } else {
          throw Exception('Failed to load data');
        }
      } else {
        return [];
      }
    } catch (e) {
      print('Error in search function: $e');
      throw Exception('Failed to connect to the server');
    }
  }

  Future<int> creatbill() async {
    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request =
        http.Request('POST', Uri.parse('$url/create_bill_user_pharma'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    var responseBody = await response.stream.bytesToString();
    var jsonData = jsonDecode(responseBody);

    idbill = jsonData["0"];
    print(idbill);
    return idbill;
  }

  Future<void> addMidi(Pharmamodel item) async {
    try {
      String? token = await UserPreferences.getToken();
      var headers = {
        'Authorization': 'Bearer $token',
      };

      var request =
          http.MultipartRequest('POST', Uri.parse('$url/addrequestuser'));

      request.headers.addAll(headers);
      request.fields.addAll({
        'quantety': '${item.counter}',
        'id_ph_medicine': item.id.toString(),
        'bill_user_id': '$idbill', // تأكد من تعريف idbill في السياق الخاص بك
      });

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        // تم إرسال البيانات بنجاح
        print('Request sent successfully');
      } else {
        // فشل في إرسال البيانات
        print('Failed to send request: ${response.reasonPhrase}');
        throw Exception('Failed to send request: ${response.reasonPhrase}');
      }
    } catch (e) {
      // حدث خطأ ما أثناء إرسال البيانات
      print('Error in addMidi function: $e');
      throw Exception('Failed to connect to the server');
    }
  }

  Future<void> deletfav(String pharmacyId) async {
    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request =
        http.Request('POST', Uri.parse('$url/deletFavoret/$pharmacyId'));

    request.headers.addAll(headers);

    setState(() {
      LikedPharmacies.instance.removePharmacy(pharmacyId);
    });
  }

  Future<void> addfav(String pharmacyId) async {
    String? token = await UserPreferences.getToken();
    var headers = {'Authorization': 'Bearer $token'};
    var request =
        http.Request('POST', Uri.parse('$url/addFavoret/$pharmacyId'));

    request.headers.addAll(headers);

    setState(() {
      LikedPharmacies.instance.addPharmacy(pharmacyId);
    });
  }

  Future<void> _refreshData() async {
    setState(() {
      fetchpha = getphas();
    });
  }

  void _incrementCounter(Pharmamodel item) {
    setState(() {
      if (item.counter < 3) item.counter++;
      updateCounterData(item);
      if (item.counter > 0) {
        showCounterControls = true;
      }
    });
  }

  void _decrementCounter(Pharmamodel item) {
    setState(() {
      if (item.counter > 0) item.counter--;
      updateCounterData(item);
      if (item.counter == 0) {
        showCounterControls = false;
      }
    });
  }

  void updateCounterData(Pharmamodel item) {
    var existingItem = counterData.firstWhere(
      (element) => element['id'] == item.id,
      orElse: () => {},
    );
    if (existingItem.isNotEmpty) {
      existingItem['counter'] = item.counter;
    } else {
      counterData.add({
        'id': item.id,
        'name_medicine': item.name_medicine,
        'counter': item.counter,
      });
    }
  }

  void _toggleConfirm(Pharmamodel item) async {
    setState(() {
      if (!item.confirm) {
        item.confirm = true;
        confirmPharma.add(item.id.toString());

        var existingItem = confirmedData.firstWhere(
          (element) => element['id'] == item.id,
          orElse: () => {},
        );
        if (existingItem.isNotEmpty) {
          existingItem['counter'] = item.counter;
        } else {
          confirmedData.add({
            'id': item.id,
            'counter': item.counter,
          });
        }
      }
    });

    await addMidi(item);
  }

  Widget buildUserItem(Pharmamodel ph, BuildContext context) {
    confirmPharma.contains(ph.id);
    return Container(
      height: 130,
      width: 410,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white54.withOpacity(0.8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Row(
          children: [
            Column(
              children: [
                SizedBox(
                  height: 120,
                  width: 120,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: ph.image.isNotEmpty
                        ? Image.asset(
                            'ProjectFina1l2/storage/app/${ph.image}',
                            fit: BoxFit.fill,
                            width: 120,
                            height: 120,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              width: 120,
                              height: 120,
                              color: Colors.white70.withOpacity(0.5),
                              child: const Icon(
                                Icons.photo_camera_back_outlined,
                                size: 50,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : Container(
                            width: 120,
                            height: 120,
                            color: Colors.white70.withOpacity(0.5),
                            child: const Icon(
                              Icons.photo_camera_back_outlined,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            SizedBox(
              width: 120,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    Text(
                      ph.name_medicine,
                      maxLines: 5,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(height: 12.5),
                    Text(
                      '${ph.price.toString()} sp',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.brown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      ph.name_company,
                      maxLines: 5,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 25),
            if (showCounterControls) ...[
              Row(
                children: <Widget>[
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (!ph.confirm)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (had < 10) ...[
                              GestureDetector(
                                onTap: () {
                                  _incrementCounter(ph);
                                  setState(() {
                                    had++;
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.greenAccent[100],
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(8),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.black,
                                    size: 15,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(width: 15),
                            Text(
                              '${ph.counter}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 15),
                            if (ph.counter > 0 && had > 0) ...[
                              GestureDetector(
                                onTap: () {
                                  _decrementCounter(ph);
                                  setState(() {
                                    had--;
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.redAccent[100],
                                    shape: BoxShape.circle,
                                  ),
                                  padding: const EdgeInsets.all(8),
                                  child: const Icon(
                                    Icons.remove,
                                    color: Colors.black,
                                    size: 15,
                                  ),
                                ),
                              ),
                            ]
                          ],
                        ),
                      const SizedBox(
                        height: 10,
                      ),
                      if (ph.counter > 0)
                        Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: ph.confirm ? Colors.green : Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextButton(
                            onPressed:
                                ph.confirm ? null : () => _toggleConfirm(ph),
                            child: const Text(
                              'Confirm',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        )
                    ],
                  )
                ],
              ),
            ]
          ],
        ),
      ),
    );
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
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const layot(), // افترض أن Home معرف سابقًا
          ),
        );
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
              height: double.infinity,
              child: Drawer(
                child: Column(
                  children: [
                    SizedBox(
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
                                      SizedBox(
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
            body: RefreshIndicator(
              onRefresh: _refreshData,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Column(
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 1,
                        height: 48,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                            bottomLeft: Radius.circular(15),
                            bottomRight: Radius.circular(15),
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
                                  fetchs = search(
                                      text); // فقط استدعاء التابع search إذا كان النص غير فارغ
                                } else {
                                  fetchs = Future.value(
                                      []); // إرجاع قائمة فارغة إذا كان النص فارغًا
                                }
                                ontap = true;
                              });
                            },
                            style: const TextStyle(
                              color: Colors.black87,
                            ),
                            onFieldSubmitted: (String value) {},
                            decoration: InputDecoration(
                              fillColor: Colors.white54,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25.7),
                                borderSide: const BorderSide(
                                    width: 0.0, style: BorderStyle.none),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25.7),
                                borderSide: const BorderSide(
                                    width: 0.0, style: BorderStyle.none),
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
                      const SizedBox(
                        height: 10,
                      ),
                      if (!isSearching) ...[
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                              child: SizedBox(
                                height: 200,
                                width: double.infinity,
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                  ),
                                  child: widget.image.isNotEmpty
                                      ? Image.asset(
                                          'ProjectFina1l2/storage/app/${widget.image}',
                                          fit: BoxFit.fill,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Container(
                                            color:
                                                Colors.white70.withOpacity(0.5),
                                            child: const Icon(
                                              Icons.photo_camera_back_outlined,
                                              size: 50,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        )
                                      : Container(
                                          color:
                                              Colors.white70.withOpacity(0.5),
                                          child: const Icon(
                                            Icons.photo_camera_back_outlined,
                                            size: 50,
                                            color: Colors.grey,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 100,
                              right: 30,
                              left: 30,
                              child: ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                                child: Container(
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 0.9),
                                  width: 100,
                                  height: 100,
                                ),
                              ),
                            ),
                            FractionalTranslation(
                              translation: const Offset(0, 1.5),
                              child: Center(
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    text: widget.PhName,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                    children: <TextSpan>[
                                      const TextSpan(text: '\n'),
                                      TextSpan(
                                        text: widget.PhPhone,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.brown,
                                          fontWeight: FontWeight.normal,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                      const TextSpan(text: '\n'),
                                      TextSpan(
                                        text:
                                            '\n${widget.Governorate_name}, ${widget.Area_name}, ${widget.street_name}',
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
                            const SizedBox(width: 25),
                            if (showCounterControls)
                              Positioned(
                                right: 45,
                                bottom: 25,
                                child: IconButton(
                                  splashRadius: 35,
                                  onPressed: () async {
                                    await _pickImageFromGallery();
                                    await addrash();
                                  },
                                  icon: const Icon(
                                    Icons.add_a_photo_outlined,
                                    color: Colors.black,
                                    size: 25,
                                  ),
                                ),
                              ),
                            if (isLoading)
                              const Positioned(
                                  right: 50,
                                  bottom: 30,
                                  child: CircularProgressIndicator()),
                            Positioned(
                                left: 45,
                                bottom: 25,
                                child: IconButton(
                                  icon: Icon(
                                    LikedPharmacies.instance.isLiked(widget.id)
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: LikedPharmacies.instance
                                            .isLiked(widget.id)
                                        ? Colors.red
                                        : null,
                                    size: 25,
                                  ),
                                  onPressed: () async {
                                    if (LikedPharmacies.instance
                                        .isLiked(widget.id)) {
                                      await deletfav(widget
                                          .id); // Call async function to delete favorite
                                      setState(() {
                                        LikedPharmacies.instance
                                            .removePharmacy(widget.id);
                                      });
                                    } else {
                                      await addfav(widget.id);
                                      setState(() {
                                        LikedPharmacies.instance
                                            .addPharmacy(widget.id);
                                      });
                                    }
                                  },
                                )),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Center(
                          child: FutureBuilder<List<Pharmamodel>>(
                            future: fetchpha,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              } else if (snapshot.hasError) {
                                return Center(
                                  child: Text(
                                    'An error occurred: ${snapshot.error}',
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                );
                              } else if (snapshot.hasData) {
                                List<Pharmamodel> listinfoph =
                                    snapshot.data ?? [];
                                if (listinfoph.isNotEmpty) {
                                  return Wrap(
                                    runSpacing: 5,
                                    // Add spacing of 5 between items
                                    children: List.generate(
                                      listinfoph.length,
                                      (index) => buildUserItem(
                                          listinfoph[index], context),
                                    ),
                                  );
                                } else {
                                  return const Center(
                                    child: Text('No pharmacies available'),
                                  );
                                }
                              } else {
                                return const Center(
                                  child: Text('No data available'),
                                );
                              }
                            },
                          ),
                        ),
                      ],
                      const SizedBox(height: 10),
                      if (!Searching && ontap)
                        FutureBuilder<List<Pharmamodel>>(
                          future: fetchs,
                          builder: (context, snapshot) {
                            switch (snapshot.connectionState) {
                              case ConnectionState.waiting:
                                return Center(
                                  child: CircularProgressIndicator(),
                                );

                              case ConnectionState.done:
                                if (snapshot.hasError) {
                                  print('An error occurred: ${snapshot.error}');
                                  return Center(
                                    child: Text(
                                      'An error occurred. Please try again later.',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  );
                                } else if (snapshot.hasData &&
                                    snapshot.data!.isNotEmpty) {
                                  List<Pharmamodel> listinfoph = snapshot.data!;
                                  return Wrap(
                                    runSpacing: 5,
                                    children: List.generate(
                                      listinfoph.length,
                                      (index) => buildUserItem(
                                          listinfoph[index], context),
                                    ),
                                  );
                                } else {
                                  return Center(
                                    child: Text('No data available'),
                                  );
                                }

                              default:
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                            }
                          },
                        )
                    ],
                  ),
                ),
              ),
            ),
            floatingActionButton: Visibility(
              visible: !showCounterControls,
              child: Positioned(
                left: 342,
                bottom: 15,
                child: FloatingActionButton(
                  onPressed: () async {
                    await creatbill();
                    showCounterControls = true;
                    counterData.length = 0;
                    confirmedData.length = 0;
                    confirmPharma.length = 0;
                    setState(() {
                      showCounterControls = true;
                      counterData.length = 0;
                      confirmedData.length = 0;
                      confirmPharma.length = 0;
                    });
                  },
                  backgroundColor:
                      // const Color.fromARGB(255, 100, 78, 200).withOpacity(0.8),
                      Colors.cyanAccent.withOpacity(0.6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.shopping_cart),
                ),
              ),
            ),
          ),
          if (!Searching)
            Positioned(
              left: 125,
              bottom: 17,
              child: Visibility(
                visible: confirmPharma.isNotEmpty || selectimage != null,
                child: Container(
                  width: 152,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    //mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        ' Place',
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => address(idbill),
                            ),
                          );
                        },
                        icon: const Icon(Icons.add_shopping_cart_outlined),
                        color: Colors.red,
                        iconSize: 25,
                      ),
                      Text(
                        'Now\t',
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (!Searching)
            Positioned(
              left: 342,
              bottom: 15,
              child: Visibility(
                visible: showCounterControls,
                child: Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Pharma(widget),
                          ),
                        );
                        showCounterControls = false;
                        counterData.length = 0;
                        confirmedData.length = 0;
                        confirmPharma.length = 0;
                        setState(() {
                          showCounterControls = false;
                          counterData.length = 0;
                          confirmedData.length = 0;
                          confirmPharma.length = 0;
                        });
                      },
                      icon: const Icon(
                        Icons.cancel_outlined,
                        size: 30,
                        color: Colors.white,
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
