import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late GoogleMapController mapController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Google Maps',
        ),

        //elevation: 10,
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                // const Text(
                //   '',
                //   style: TextStyle(fontSize: 10),
                // ),

                SizedBox(height: 717, child: Image.asset('images/123456.jpg')),
                // const GoogleMap(
                //   initialCameraPosition: CameraPosition(
                //     target: _center,
                //     zoom: 13.0,
                //   ),
                // ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 27, left: 67.6, right: 50),
              child: Container(
                height: 27,
                width: 400,
                color: Colors.white,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                  child: TextFormField(
                    //controller: searchController,
                    keyboardType: TextInputType.text,
                    cursorColor: Colors.black,
                    onTap: () {
                      setState(() {});
                    },
                    onChanged: (text) async {
                      setState(() {});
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
                      contentPadding:
                          const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 0.0),
                      //hintText: hintText,
                      hintStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45,
                      ),
                      filled: true,
                      hintText: 'Search here...',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
