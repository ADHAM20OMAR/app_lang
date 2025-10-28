import 'package:flutter/material.dart';
import 'package:toku_lang_app/components/phrases_item.dart';
import 'package:toku_lang_app/models/phrases.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({super.key});

  final List<Phrases> phrases = const [
    Phrases(
      jpPhrase: 'kimi wa kimasu ka?',
      enPhrase: 'are you coming',
      sound: 'assets/sounds/phrases/are_you_coming.wav',
    ),
    Phrases(
      jpPhrase: 'kōdoku o wasurenaide',
      enPhrase: 'do not forget to subscribe',
      sound: 'assets/sounds/phrases/dont_forget_to_subscribe.wav',
    ),
    Phrases(
      jpPhrase: 'kibun wa dō desu ka?',
      enPhrase: 'how are you feeling',
      sound: 'assets/sounds/phrases/how_are_you_feeling.wav',
    ),
    Phrases(
      jpPhrase: 'anime ga daisuki',
      enPhrase: 'i love anime',
      sound: 'assets/sounds/phrases/i_love_anime.wav',
    ),
    Phrases(
      jpPhrase: 'puroguramingu wa kantan desu',
      enPhrase: 'programming is easy',
      sound: 'assets/sounds/phrases/programming_is_easy.wav',
    ),
    Phrases(
      jpPhrase: 'puroguramingu ga daisuki',
      enPhrase: 'i love programming',
      sound: 'assets/sounds/phrases/i_love_programming.wav',
    ),
    Phrases(
      jpPhrase: 'anata no namae wa nan desu ka?',
      enPhrase: 'what is your name',
      sound: 'assets/sounds/phrases/what_is_your_name.wav',
    ),
    Phrases(
      jpPhrase: 'doko e ikimasu ka?',
      enPhrase: 'where are you going',
      sound: 'assets/sounds/phrases/where_are_you_going.wav',
    ),
    Phrases(
      jpPhrase: 'hai, ikimasu',
      enPhrase: 'yes im coming',
      sound: 'assets/sounds/phrases/yes_im_coming.wav',
    ),
    Phrases(
      jpPhrase: 'doko e ikimasu ka?',
      enPhrase: 'where are you going',
      sound: 'assets/sounds/phrases/where_are_you_going.wav',
    ),
    Phrases(
      jpPhrase: 'hai, ikimasu',
      enPhrase: 'yes im coming',
      sound: 'assets/sounds/phrases/yes_im_coming.wav',
    ),

    Phrases(
      jpPhrase: 'doko e ikimasu ka?',
      enPhrase: 'where are you going',
      sound: 'assets/sounds/phrases/where_are_you_going.wav',
    ),
    Phrases(
      jpPhrase: 'hai, ikimasu',
      enPhrase: 'yes im coming',
      sound: 'assets/sounds/phrases/yes_im_coming.wav',
    ),
    Phrases(
      jpPhrase: 'doko e ikimasu ka?',
      enPhrase: 'where are you going',
      sound: 'assets/sounds/phrases/where_are_you_going.wav',
    ),
    Phrases(
      jpPhrase: 'hai, ikimasu',
      enPhrase: 'yes im coming',
      sound: 'assets/sounds/phrases/yes_im_coming.wav',
    ),
    Phrases(
      jpPhrase: 'doko e ikimasu ka?',
      enPhrase: 'where are you going',
      sound: 'assets/sounds/phrases/where_are_you_going.wav',
    ),
    Phrases(
      jpPhrase: 'hai, ikimasu',
      enPhrase: 'yes im coming',
      sound: 'assets/sounds/phrases/yes_im_coming.wav',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Phrases',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Color.fromARGB(255, 34, 131, 187),
      ),
      body: ListView.builder(
        itemCount: phrases.length,
        itemBuilder: (context, index) {
          return PhrasesItem(phrases: phrases[index]);
        },
      ),
    );
  }

  List<Widget> getPhrases(List<Phrases> phrases) {
    List<Widget> phrasesList = [];

    for (int y = 0; y < phrases.length; y++) {
      phrasesList.add(PhrasesItem(phrases: phrases[y]));
    }
    return phrasesList;
  }
}
