import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SociaMediaIcon extends StatelessWidget {
  SociaMediaIcon({
    super.key,
    required this.socialMedia,
    required this.socialMediaLinks,
  });

  String socialMedia;
  String socialMediaLinks;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: CircleAvatar(
        backgroundColor: Colors.transparent,
        backgroundImage: AssetImage("assets/images/$socialMedia"),
        radius: 50,
      ),
      onTap: () {
        launchUrl(
          Uri.parse(socialMediaLinks),
          mode: LaunchMode.externalApplication,
        );
      },
    );
  }
}
