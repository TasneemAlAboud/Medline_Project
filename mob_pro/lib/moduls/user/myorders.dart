import 'package:flutter/material.dart';

import 'orderacc.dart';
import 'orderoni.dart';
import 'orderreject.dart';

class myorder extends StatefulWidget {
  const myorder({super.key});

  @override
  State<myorder> createState() => _myorder();
}

class _myorder extends State<myorder> {
  int currentindex = 1;
  List<Widget> screens = [
    const orderacc(),
    const Orderoni(),
    const orderreject()
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Column(
              children: [
                Container(
                  color:
                      const Color.fromARGB(255, 167, 203, 232).withOpacity(0.4),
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
                      TextButton(
                          onPressed: () {
                            setState(() {
                              currentindex = 2;
                            });
                          },
                          child: Text(
                            'Reject',
                            style: TextStyle(
                                color: currentindex == 2
                                    ? Colors.red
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
    );
  }
}
