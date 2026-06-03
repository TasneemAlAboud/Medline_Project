// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

class backgroundimage extends StatelessWidget {
  const backgroundimage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: [
          Colors.blueGrey.withOpacity(0.3),
          Colors.blueGrey.withOpacity(0.3),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(bounds),
      blendMode: BlendMode.color,
      child: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('images/medicine.jpg'),
              fit: BoxFit.fitHeight,
              opacity: 0.5,
              colorFilter: ColorFilter.mode(
                Colors.transparent,
                BlendMode.lighten,
              )),
        ),
      ),
    );
  }
}
