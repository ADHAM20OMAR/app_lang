import 'package:flutter/material.dart';
import 'package:toku_lang_app/components/category_item.dart';
import 'package:toku_lang_app/screens/family_members_page.dart';
import 'package:toku_lang_app/screens/numbers_page.dart';
import 'package:toku_lang_app/screens/phrases_page.dart';
import 'package:toku_lang_app/screens/colors_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Toku',
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        backgroundColor: Color(0xff46322B),
      ),

      body: Column(
        children: [
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return NumbersPage();
                  },
                ),
              );
            },
            text: 'Numbers',
            color: Color(0xffEF9235),
          ),
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return FamilyMembersPage();
                  },
                ),
              );
            },

            text: 'Family Members',
            color: Color(0xff558B37),
          ),
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ColorsPage();
                  },
                ),
              );
            },
            text: 'Color',
            color: Color(0xff79359F),
          ),
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return PhrasesPage();
                  },
                ),
              );
            },
            text: ' Phrases',
            color: Color.fromARGB(255, 34, 131, 187),
          ),
        ],
      ),
    );
  }
}
