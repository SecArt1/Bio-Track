import 'package:flutter/material.dart';
// Import localization
import 'package:bio_track/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:bio_track/l10n/language_provider.dart';

class AboutPage extends StatelessWidget {
  final List<Map<String, String>> teamMembers = [
    {
      "name": "Dr. Amira El-sonbaty",
      "image": "assets/Dr. Amira.jpg"
    },
    {
      "name": "Aya Aymen Mansour Elsalamony",
      "image": "assets/Aya Aymen .jpg"
    },
    {
      "name": "Aya Abbas Mohamed Abbas",
      "image": "assets/Aya Abbas .jpg"
    },
    {
      "name": "Tuqa Elsaeed Ibrahim Elsaeed",
      "image": "assets/Tuqa Elsaeed .jpg"
    },
    {
      "name": "Haneen Mohamed Siyaam",
      "image": "assets/Haneen Siyaam .jpg"
    },
    {
      "name": "AbdELRhman Elsayed Ali Hefny",
      "image": "assets/AbdELRhman Hefny .jpg"
    },
    {
      "name": "Abdelrahman Elsayed Mohamed Hamouda",
      "image": "assets/Abdelrahman Hamouda.jpg"
    },
    {
      "name": "Abdelrahman Fawzy Abdelrahman Mohamed",
      "image": "assets/Abdelrahman Fawzy .jpg"
    },
    {
      "name": "Mohamed Sabry Elsaadwi",
      "image": "assets/Mohamed Sabry.jpg"
    },
    {
      "name": "Mohamed Abdelnaser Ibrahim Elawady",
      "image": "assets/Mohamed Elawady .jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isArabic = languageProvider.isArabic;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          localizations.translate("about_us"),
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xff0383c2),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              localizations.translate("about_description"),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              localizations.translate("team_members"),
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: teamMembers.length,
              itemBuilder: (context, index) {
                return buildTeamMember(
                  teamMembers[index]["name"]!,
                  teamMembers[index]["image"]!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTeamMember(String name, String imagePath) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: AssetImage(imagePath),
          backgroundColor: Colors.grey[300],
        ),
        title: Text(name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      ),
    );
  }
}
