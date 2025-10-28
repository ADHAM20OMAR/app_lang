import 'package:flutter/material.dart';
import 'package:toku_lang_app/models/phrases.dart';
import 'package:audioplayers/audioplayers.dart';

class PhrasesItem extends StatelessWidget {
  const PhrasesItem({super.key, required this.phrases});

  final Phrases phrases;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color.fromARGB(255, 34, 131, 187),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  phrases.jpPhrase,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  phrases.enPhrase,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () {
              final player = AudioPlayer();
              player.play(AssetSource(phrases.sound));
            },

            icon: Icon(Icons.play_arrow, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }
}
