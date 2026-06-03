import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import '../../constant.dart';
import '../../models/pharmacy/orderonimodel.dart';
import '../user/user_preferences.dart';
import 'MapPage.dart';

class dOrderoni extends StatefulWidget {
  const dOrderoni({super.key});

  @override
  State<dOrderoni> createState() => _dOrderoni();
}

class _dOrderoni extends State<dOrderoni> {
  late Future<List<Orderonimodel>> futureBills;

  @override
  void initState() {
    super.initState();
    futureBills = getBills();
  }

  Future<List<Orderonimodel>> getBills() async {
    String? token = await UserPreferences.getToken();

    var headers = {'Authorization': 'Bearer $token'};
    var response = await http.get(
      Uri.parse('$url/ShowBillNotYetAcceptByDriver'),
      headers: headers,
    );

    var jsonResponse = jsonDecode(response.body);

    if (jsonResponse is Map<String, dynamic> && jsonResponse['data'] is List) {
      var data = jsonResponse['data'] as List;

      return data
          .whereType<Map<String, dynamic>>()
          .map((item) => Orderonimodel.fromJson(item))
          .toList();
    }

    return [];
  }

  Future<void> _refreshData() async {
    setState(() {
      futureBills = getBills();
    });
  }

  Future<void> getTokenExample() async {
    String? userId = await UserPreferences.getToken();
    print('User Token => => => => => => => => => : $userId');
  }

  List<String> confirmPharma = [];

  List<Map<String, dynamic>> confirmedData = [];

  // void _toggleConfirm(Orderonimodel item) async {
  //   setState(() {
  //     if (!item.confirm) {
  //       item.confirm = true;
  //       confirmPharma.add(item.Bill_ID.toString());
  //
  //       confirmedData.firstWhere(
  //         (element) => element['Bill ID'] == item.Bill_ID,
  //         orElse: () => {},
  //       );
  //
  //       confirmedData.add({
  //         'id': item.Bill_ID,
  //       });
  //     }
  //   }
  //   );
  //   await accbill(item.Bill_ID);
  // }

  Future<void> accbill(String bill_id, Orderonimodel item) async {
    String? token = await UserPreferences.getToken();
    var headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token'
    };
    var request =
        http.Request('POST', Uri.parse('$url/AcceptBillUserByDriver/$bill_id'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      print(await response.stream.bytesToString());
      setState(() {
        if (!item.confirm) {
          item.confirm = true;
          confirmPharma.add(item.Bill_ID.toString());

          confirmedData.firstWhere(
            (element) => element['Bill ID'] == item.Bill_ID,
            orElse: () => {},
          );

          confirmedData.add({
            'id': item.Bill_ID,
          });
        }
      });
    } else {
      print(response.reasonPhrase);
    }
  }

  @override
  Widget build(BuildContext context) {
    getTokenExample();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: RefreshIndicator(
          onRefresh: _refreshData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            child: FutureBuilder<List<Orderonimodel>>(
              future: futureBills,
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
                    } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                      // تخطي الفاتورة الأولى
                      List<Orderonimodel> listinfoph = snapshot.data!
                          .where((order) => order.Bill_ID.isNotEmpty)
                          .toList();

                      if (listinfoph.isEmpty) {
                        return const Center(child: Text('No data available'));
                      }

                      return Wrap(
                        children: List.generate(
                          listinfoph.length,
                          (index) => _buildyetbill(listinfoph[index], context),
                        ),
                      );
                    } else {
                      return const Center(child: Text('No data available'));
                    }

                  default:
                    return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildyetbill(Orderonimodel oo, BuildContext context) {
    oo.calculateTotalPrice();

    confirmPharma.contains(oo.Bill_ID);

    return Padding(
      padding: const EdgeInsets.only(right: 5, left: 5, top: 5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          color: Colors.white.withOpacity(0.8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(3.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20.0),
                          child: oo.image_ph.isNotEmpty
                              ? Image.asset(
                                  'ProjectFina1l2/storage/app/${oo.image_ph}',
                                  fit: BoxFit.fill,
                                  width: 140,
                                  height: 90,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                    width: 140,
                                    height: 90,
                                    color: Colors.white70.withOpacity(0.5),
                                    child: const Icon(
                                      Icons.photo_camera_back_outlined,
                                      size: 50,
                                      color: Colors.grey,
                                    ),
                                  ),
                                )
                              : Container(
                                  width: 140,
                                  height: 90,
                                  color: Colors.white70.withOpacity(0.5),
                                  child: const Icon(
                                    Icons.photo_camera_back_outlined,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      oo.PhName,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        const FaIcon(
                                          FontAwesomeIcons.phoneVolume,
                                          size: 15,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          oo.PhPhone,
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
                                const SizedBox(width: 15),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      oo.Bill_ID.isNotEmpty
                                          ? '#  ${oo.Bill_ID}'
                                          : '#Unknown',
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        const FaIcon(
                                          FontAwesomeIcons.map,
                                          size: 15,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          '${oo.Governorate_name_Ph}\t${oo.Area_name_ph}\t${oo.street_name}',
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
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            setState(() {
                              oo.isExpand = !oo.isExpand;
                            });
                          },
                          child: Text(
                            oo.isExpand ? 'Hide Details' : 'Show Details',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              oo.isExpand = !oo.isExpand;
                            });
                          },
                          icon: Icon(
                            oo.isExpand
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                            size: 33,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    if (oo.isExpand)
                      Column(
                        children: [
                          const SizedBox(height: 5),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                if (oo.image_rasheta.isNotEmpty)
                                  GestureDetector(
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
                                                child: Image.asset(
                                                  'ProjectFina1l2/storage/app/${oo.image_rasheta}',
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
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20.0),
                                      child: oo.image_rasheta.isNotEmpty
                                          ? Image.asset(
                                              'ProjectFina1l2/storage/app/${oo.image_rasheta}',
                                              fit: BoxFit.fill,
                                              width: 95,
                                              height: 95,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Container(
                                                width: 100,
                                                height: 100,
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
                                              width: 100,
                                              height: 110,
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
                                const SizedBox(width: 5),
                                Wrap(
                                  spacing: 5,
                                  runSpacing: 5,
                                  children: oo.medicines.map((medicine) {
                                    return _buildMedicineItem(medicine, oo);
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Total Price :\t\t${oo.total_price} sp',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(width: 140),
                              CircleAvatar(
                                  backgroundColor: Colors.white70,
                                  radius: 19,
                                  child: IconButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => MapPage(),
                                          ),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.location_on_outlined,
                                        color: Colors.red,
                                      )))
                            ],
                          ),
                          const Text(
                            '__________________________________________________________',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 5),
                          Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const Text(
                                  '  Waitting for Your Accept..',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(
                                  width: 111,
                                ),
                                Container(
                                  height: 35,
                                  decoration: BoxDecoration(
                                    color:
                                        oo.confirm ? Colors.green : Colors.red,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: TextButton(
                                    onPressed: oo.confirm
                                        ? null // تعطيل الزر عندما يكون oo.confirm صحيحًا
                                        : () {
                                            accbill(oo.Bill_ID, oo);
                                            _refreshData(); // تنفيذ الوظيفة عندما يكون oo.confirm خطأ
                                          },
                                    child: const Text(
                                      'Accept',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                const FaIcon(
                                  FontAwesomeIcons.map,
                                  color: Colors.blueGrey,
                                  size: 15,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  'Ad.Customer : ${oo.Governorate_name_Ph_u}\t${oo.Area_name_ph_u}\t${oo.street_name_u}',
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blueGrey),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMedicineItem(Medicine medicine, Orderonimodel order) {
    String quantity = order.quantety_request[order.medicines.indexOf(medicine)];

    return Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.0),
        child: Container(
          color: Colors.white70.withOpacity(0.5),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.0),
                  child: medicine.image.isNotEmpty
                      ? Image.asset(
                          'ProjectFina1l2/storage/app/${medicine.image}',
                          fit: BoxFit.fill,
                          width: 100,
                          height: 100,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            width: 100,
                            height: 100,
                            color: Colors.white70.withOpacity(0.5),
                            child: const Icon(
                              Icons.photo_camera_back_outlined,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : Container(
                          width: 100,
                          height: 100,
                          color: Colors.white70.withOpacity(0.5),
                          child: const Icon(
                            Icons.photo_camera_back_outlined,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                ),
                const SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      medicine.name_medicine,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(height: 12.5),
                    Text(
                      medicine.price.toString(),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.brown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$quantity',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
