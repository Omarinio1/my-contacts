import 'package:app1/icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MyContacts extends StatelessWidget {
  MyContacts({super.key});

  Map<String, String> socialMedia = {
    "WhatsApp-GreenSquare-Logo.wine.png": "https://wa.me/+201501665010",
    "LinkedIn-Icon-Logo.wine.png":
        "https://www.linkedin.com/in/omar-hossam-178aa6322/",
    "Facebook-f_Logo-Blue-Logo.wine.png":
        "https://www.facebook.com/omar.hossam.955102?locale=ar_AR",
    "YouTube-Icon-Full-Color-Logo.wine.png":
        "https://www.youtube.com/@omarhossam4968",
  };

  @override
  Widget build(BuildContext my_context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 90),
              CircleAvatar(
                backgroundImage: AssetImage("assets/images/omarinio.jpg"),
                radius: 100,
              ),
              SizedBox(height: 20),
              Text(
                "Omarinio",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 10),
              Row(
                // mainAxisAlignment:MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "01501665010",
                    style: TextStyle(fontSize: 22, color: Colors.grey),
                  ),
                  SizedBox(height: 20),
                  IconButton(
                    onPressed: () {
                      launchUrl(Uri.parse("tel:01501665010"));
                    },
                    icon: Icon(Icons.phone, size: 25, color: Colors.grey),
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  launchUrl(Uri.parse("tel:01501665010"));
                },
                icon: Icon(Icons.person_add, color: Colors.black),
                label: Text(
                  "Add to My Contacts",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
              SizedBox(height: 50),
              GridView.builder(
                itemCount: socialMedia.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemBuilder: (my_context, index) {
                  return SociaMediaIcon(
                    socialMedia: socialMedia.keys.toList()[index],
                    socialMediaLinks: socialMedia.values.toList()[index],
                  );
                },
                // physics: BouncingScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.all(20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
