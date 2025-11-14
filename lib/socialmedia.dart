import 'package:flutter/material.dart';
import 'package:social_media/model/userdata.dart';
import 'package:social_media/views/infoheader.dart';
import 'package:social_media/views/mainhead.dart';
import 'package:social_media/views/friendlist.dart';
import 'package:social_media/views/postlist.dart';
class SocialMedia extends StatefulWidget {
  const SocialMedia({super.key});

  @override
  State<SocialMedia> createState() => _SocialMediaState();
}

class _SocialMediaState extends State<SocialMedia> {
  UserData userdata = UserData();

  var followTxtStyle = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        shrinkWrap: true,
        children: [
        Mainheader(userdata: UserData()), 
      Infoheader(userdata: UserData()),
      Friendlist(userdata: UserData()),
      const SizedBox(height: 20),
      Padding(padding: const EdgeInsets.only(left: 8.0), child: Row(
        children: [Text('Posts', style: followTxtStyle),],),),
        const SizedBox(height: 10),
        Postlist(userdata: UserData()),

      ],
      ),
    );
  }
}
