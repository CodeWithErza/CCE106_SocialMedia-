import 'package:flutter/material.dart';
import 'package:social_media/model/userpost.dart';
import 'package:social_media/views/profileview.dart' show ProfileView;
import '../model/userdata.dart';


class Postlist extends StatefulWidget {
  const Postlist({super.key, required this.userdata});

  final UserData userdata;

  @override
  State<Postlist> createState() => _PostlistState();
}

class _PostlistState extends State<Postlist> {
  var nametxtStyle = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  gotoPage(BuildContext context, dynamic page){
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Widget buttons(Userpost userPost) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: (userPost.isLiked)? Colors.blue : Colors.grey,
          ),
          onPressed: (){
            setState(() {
              userPost.isLiked = (userPost.isLiked)? false : true;
            });
          },
          icon: const Icon(Icons.thumb_up),
          label: const Text('Like'),
        ),
        TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: Colors.grey,
          ),
          onPressed: (){},
          icon: const Icon(Icons.chat_bubble),
          label: const Text('Comment'),
        ),
        TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: Colors.grey,
          ),
          onPressed: (){},
          icon: const Icon(Icons.share),
          label: const Text('Share'),
        ),
      ],
    );
  
  Widget postCount(Userpost userPost) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text('${userPost.numComments} Comments'),
        const SizedBox(width: 20),
        Text('${userPost.numShares} Shares'),
      ],
    ),
  );

  Widget postImage(Userpost userpost) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0), 
    child: Container(
      height: 350,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(userpost.postimg),
          fit: BoxFit.fill,
        ),
      ),
    )
  );

  Widget postHeader(Userpost userpost) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child:CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage(userpost.userimg),
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Text(userpost.username, style: nametxtStyle),
        Row(
          children: [
            Text('${userpost.time} . '),
            const Icon(Icons.people, size: 18),
          ],
        ),
      ],
    ),
    ],
  );

  Widget showPost(Userpost userpost) => Column(
    children: [
      postHeader(userpost),
      Container(
        margin: EdgeInsets.all(8.0),
        child: Row(children: [Text(userpost.postContent, style: nametxtStyle)],)
      ),
      postImage(userpost),
      postCount(userpost),
      const Divider(),
      buttons(userpost),
      const SizedBox(height: 10,),
    ],
  );
  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.userdata.userList.map((userPost) {
        return InkWell(
          onTap: () {
            gotoPage(context, ProfileView(userPost: userPost));
          },
          child: showPost(userPost),
        );
      }).toList(),
    );
  }
}