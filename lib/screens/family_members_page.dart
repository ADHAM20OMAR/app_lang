import 'package:flutter/material.dart';
import 'package:toku_lang_app/components/family_item.dart';
import 'package:toku_lang_app/models/family.dart';

class FamilyMembersPage extends StatelessWidget {
  const FamilyMembersPage({super.key});

  final List<Family> members = const [
    Family(
      image: 'assets/images/family_members/family_grandfather.png',
      jpName: 'sofu / ojiisan',
      enName: 'grand father',
      sound: 'assets/sounds/family_members/grand_father.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_grandmother.png',
      jpName: 'sobo / obaasan',
      enName: 'grand mother',
      sound: 'assets/sounds/family_members/grand_mother.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_father.png',
      jpName: 'chichi / otōsan',
      enName: 'father',
      sound: 'assets/sounds/family_members/father.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_mother.png',
      jpName: 'haha / okāsan',
      enName: 'mother',
      sound: 'assets/sounds/family_members/mother.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_son.png',
      jpName: 'musuko',
      enName: 'son',
      sound: 'assets/sounds/family_members/son.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_daughter.png',
      jpName: 'musume',
      enName: 'daughter',
      sound: 'assets/sounds/family_members/daughter.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_older_brother.png',
      jpName: 'ani / onīsan',
      enName: 'older bother',
      sound: 'assets/sounds/family_members/older_bother.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_older_sister.png',
      jpName: 'ane / onēsan',
      enName: 'older sister',
      sound: 'assets/sounds/family_members/older_sister.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_younger_brother.png',
      jpName: 'otōto',
      enName: 'younger brohter',
      sound: 'assets/sounds/family_members/younger_brohter.wav',
    ),
    Family(
      image: 'assets/images/family_members/family_younger_sister.png',
      jpName: 'imōto',
      enName: 'younger sister',
      sound: 'assets/sounds/family_members/younger_sister.wav',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Family Members',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        backgroundColor: Color(0xff46322B),
      ),
      body: ListView.builder(
        itemCount: members.length,
        itemBuilder: (context, index) {
          return FamilyItem(member: members[index]);
        },
      ),
    );
  }

  List<Widget> getFamily(List<Family> members) {
    List<Widget> familyList = [];

    for (int x = 0; x < members.length; x++) {
      familyList.add(FamilyItem(member: members[x]));
    }
    return familyList;
  }
}
