import 'package:flutter/material.dart';
import '../model/userdata.dart';
import '../model/userpost.dart';
import '../model/usercomment.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key, required this.userPost});

  final Userpost userPost;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _commentController = TextEditingController();
  bool _showCommentInput = false;
  final UserData userdata = UserData();

  final TextStyle nameTxtStyle = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  final TextStyle boldTxtStyle = const TextStyle(
    fontWeight: FontWeight.bold,
  );

  final TextStyle boldTxtStyle1 = const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 16,
  );
  Widget commentBtn(Usercomment userComment) => Padding(padding: 
  const EdgeInsets.symmetric(horizontal: 10),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Text(userComment.commentTime),
      const SizedBox(width: 15),
      const Text('Like'),
      const SizedBox(width: 15),
      const Text('Reply'),

    ],
  ),
  );
  Widget commentDesc(Usercomment userComment) => Padding(
    padding: const EdgeInsets.all(4.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          userComment.commenterName, 
          style: boldTxtStyle,
        ),
        const SizedBox(height: 2),
        Text(
          userComment.commentContent,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    ),
  );
  Widget commentSpace(Usercomment userComment) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: Color.fromARGB(35, 158, 158, 158),
      borderRadius: BorderRadius.circular(15),
    ),
    child: commentDesc(userComment),
  );

    Widget commenterPic(Usercomment userComment) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: CircleAvatar(
      radius: 20,
      backgroundImage: AssetImage(userComment.commenterImg),
    ),
  );

  Widget usercommenterline(Usercomment userComment) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      commenterPic(userComment),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          commentSpace(userComment),
          commentBtn(userComment),
        ],
      ),
    ],
  );
  Widget userpostdetails(Usercomment userComment) => Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      const SizedBox(height: 15),
      usercommenterline(userComment),
    ],
  );
  Widget commenters(Userpost userPost) => Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Text(userPost.numShares, style: boldTxtStyle),
          ],
        ),
      ),
      const SizedBox(height: 15),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Text('All Comments', style: boldTxtStyle),
          const Icon(Icons.arrow_drop_down) ,
          const SizedBox(height: 15,),
          
        ],
      ),)
    ],
  );

  Widget buttons(Userpost userPost) => Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      const Divider(color: Colors.grey),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: userPost.isLiked ? Colors.blue : Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  userPost.isLiked = !userPost.isLiked;
                });
              },
              icon: Icon(Icons.thumb_up, size: 20, color: userPost.isLiked ? Colors.blue : Colors.grey),
              label: Text('Like', style: TextStyle(color: userPost.isLiked ? Colors.blue : Colors.grey)),
            ),
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: _showCommentInput ? Colors.blue : Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  _showCommentInput = !_showCommentInput;
                  if (_showCommentInput) {
                    // Scroll to bottom when showing comment input
                    Future.delayed(const Duration(milliseconds: 100), () {
                      if (mounted) {
                        Scrollable.ensureVisible(
                          context,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      }
                    });
                  }
                });
              },
              icon: Icon(Icons.chat_bubble, size: 20, color: _showCommentInput ? Colors.blue : Colors.grey),
              label: Text('Comment', style: TextStyle(color: _showCommentInput ? Colors.blue : Colors.grey)),
            ),
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey,
              ),
              onPressed: () {},
              icon: const Icon(Icons.share, size: 20),
              label: const Text('Share'),
            ),
          ],
        ),
      ),
      const Divider(color: Colors.grey),
    ],
  );
  Widget userline(Userpost userPost) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage(userPost.userimg),
        ),
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(userPost.username, style: nameTxtStyle),
          const SizedBox(height: 5),
          Row(
            children: [
              Text(userPost.time),
              const Text(' . '),
              const Icon(Icons.group, size: 15, color: Colors.grey,),
            ],
          ),
        ],
      ),
    ],
  );
  Widget postImage(Userpost userPost) => Padding(
    padding: const EdgeInsets.all(10), 
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(children: [Text(userPost.postContent)],),
        const SizedBox(height: 15),
        Container(
          height: 350,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(userPost.postimg),
              fit: BoxFit.fill,
            ),
          ),
        )
      ],
    )
  );

  void _addComment() {
    if (_commentController.text.trim().isNotEmpty) {
      final newComment = Usercomment(
        commenterName: 'Era Dumangcas',
        commenterImg: 'images/person7.png', 
        commentContent: _commentController.text,
        commentTime: 'Just now',
      );
      
      setState(() {
        userdata.commentList.insert(0, newComment);
        _commentController.clear();
        _showCommentInput = false;
      });
    }
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        bottomOpacity: 0,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              shrinkWrap: true,
              children: [
                userline(widget.userPost),
                postImage(widget.userPost),
                buttons(widget.userPost),
                commenters(widget.userPost),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: userdata.commentList.length,
                  itemBuilder: (context, index) {
                    // Sort comments by time (oldest first)
                    final sortedComments = List<Usercomment>.from(userdata.commentList)
                      ..sort((a, b) => a.commentTime.compareTo(b.commentTime));
                    return userpostdetails(sortedComments[index]);
                  },
                ),
                const SizedBox(height: 60), // Space for the input field
              ],
            ),
          ),
          if (_showCommentInput)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF808080).withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: 'Write a comment...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 12.0,
                        ),
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _addComment(),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.blue),
                    onPressed: _addComment,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}