import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:mob_pro/moduls/user/user_preferences.dart';
import '../../constant.dart';
import '../../models/pharmacy/orderonimodel.dart';

class Orderoni extends StatefulWidget {
  const Orderoni({super.key});

  @override
  State<Orderoni> createState() => _Orderoni();
}

class _Orderoni extends State<Orderoni> {
  late Future<List<Orderonimodel>> futureBills;
  late Future<List<Orderonimodel>> futureBillsa;

  @override
  void initState() {
    super.initState();
    futureBills = getBills();
  }

  Future<List<Orderonimodel>> getBills() async {
    try {
      String? token = await UserPreferences.getToken();
      var headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };

      var responseNotYet = await http.get(
        Uri.parse('$url/ShowBillNotYetAccUserbyUser'),
        headers: headers,
      );

      var responseAcc = await http.get(
        Uri.parse('$url/ShowBillacceUserbyUser'),
        headers: headers,
      );

      if (responseNotYet.statusCode == 200 && responseAcc.statusCode == 200) {
        var jsonResponseNotYet = jsonDecode(responseNotYet.body);
        var jsonResponseAcc = jsonDecode(responseAcc.body);

        List<Orderonimodel> orders = [];

        if (jsonResponseNotYet is Map<String, dynamic> &&
            jsonResponseNotYet['data'] is List) {
          var dataNotYet = jsonResponseNotYet['data'] as List;
          orders.addAll(dataNotYet
              .whereType<Map<String, dynamic>>()
              .map((item) => Orderonimodel.fromJson(item))
              .toList());
        }

        if (jsonResponseAcc is Map<String, dynamic> &&
            jsonResponseAcc['data'] is List) {
          var dataAcc = jsonResponseAcc['data'] as List;
          orders.addAll(dataAcc
              .whereType<Map<String, dynamic>>()
              .map((item) => Orderonimodel.fromJson(item))
              .toList());
        }

        // إزالة الملاحظات المكررة بناءً على Bill_ID
        Map<String, Orderonimodel> uniqueOrders = {};
        for (var order in orders) {
          uniqueOrders[order.Bill_ID] = order;
        }

        return uniqueOrders.values.toList();
      } else {
        throw Exception(
            'Failed to load bills: ${responseNotYet.statusCode} / ${responseAcc.statusCode}');
      }
    } catch (e) {
      print('Error fetching bills: $e');
      return []; // يمكنك التعامل مع الخطأ هنا بطريقة مختلفة حسب احتياجات تطبيقك
    }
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
                    } else if (snapshot.hasData) {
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
                      // If snapshot.hasData is false or snapshot.data is empty
                      return const Center(child: CircularProgressIndicator());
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
                            ],
                          ),
                          const Text(
                            '__________________________________________________________',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 5),
                          const Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  '  Waitting for Accepted..',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey,
                                  ),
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
