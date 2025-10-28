import 'package:flutter/material.dart';
import 'package:toku_lang_app/components/color_item.dart';
import 'package:toku_lang_app/models/colors.dart';

class ColorsPage extends StatelessWidget {
  const ColorsPage({super.key});

  final List<Colorc> colorss = const [
    Colorc(
      image: 'assets/images/colors/color_black.png',
      jpName: 'kuro',
      enName: 'Black',
      sound: 'assets/sounds/colors/black.wav',
    ),
    Colorc(
      image: 'assets/images/colors/color_brown.png',
      jpName: 'chairo',
      enName: 'Brown',
      sound: 'assets/sounds/colors/brown.wav',
    ),
    Colorc(
      image: 'assets/images/colors/color_dusty_yellow.png',
      jpName: 'haiiro-gachi kiiro*',
      enName: 'Dusty Yellow',
      sound: 'assets/sounds/colors/dusty yellow.wav',
    ),
    Colorc(
      image: 'assets/images/colors/color_gray.png',
      jpName: 'haiiro',
      enName: 'Gray',
      sound: 'assets/sounds/colors/gray.wav',
    ),
    Colorc(
      image: 'assets/images/colors/color_green.png',
      jpName: 'midori',
      enName: 'Green',
      sound: 'assets/sounds/colors/green.wav',
    ),
    Colorc(
      image: 'assets/images/colors/color_red.png',
      jpName: 'aka',
      enName: 'Red',
      sound: 'assets/sounds/colors/red.wav',
    ),
    Colorc(
      image: 'assets/images/colors/color_white.png',
      jpName: 'shiro',
      enName: 'White',
      sound: 'assets/sounds/colors/white.wav',
    ),
    Colorc(
      image: 'assets/images/colors/yellow.png',
      jpName: 'kiiro',
      enName: 'Yellow',
      sound: 'assets/sounds/colors/yellow.wav',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Colors',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Color(0xff46322B),
      ),
      body: ListView.builder(
        itemCount: colorss.length,
        itemBuilder: (context, index) {
          return ColorItem(colorss: colorss[index]);
        },
      ),
    );
  }

  List<Widget> getColor(List<Color> colors) {
    List<Widget> colorList = [];

    for (int i = 0; i < colorss.length; i++) {
      colorList.add(ColorItem(colorss: colorss[i]));
    }
    return colorList;
  }
}
