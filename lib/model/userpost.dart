class Userpost {
  final String userimg;
  final String username;
  final String time;
  final String postContent;
  final String postimg;
  final String numComments;
  final String numShares;
  bool isLiked;

  Userpost({
    required this.userimg,
    required this.username,
    required this.time,
    required this.postContent,
    required this.postimg,
    required this.numComments,
    required this.numShares,
    required this.isLiked,
  });
}
