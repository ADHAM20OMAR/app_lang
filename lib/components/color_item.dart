import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku_lang_app/models/colors.dart';

class ColorItem extends StatelessWidget {
  const ColorItem({super.key, required this.colorss});
  final Colorc colorss;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: Color(0xff79359F),
      child: Row(
        children: [
          Container(
            color: Color(0xffFFF6DC),
            child: Image.asset(colorss.image),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  colorss.jpName,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  colorss.enName,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () {
              final player = AudioPlayer();
              player.play(AssetSource(colorss.sound));
            },

            icon: Icon(Icons.play_arrow, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }
}
