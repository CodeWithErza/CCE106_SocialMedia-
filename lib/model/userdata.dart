import 'friend.dart';
import 'account.dart';
import 'userpost.dart';
import 'usercomment.dart';

class UserData {
  List<Userpost> userList = [
    Userpost(
      userimg: "images/person1.png",
      username: "John Doe",
      time: "2 hrs ago",
      postContent: "Had a great day at the beach!",
      postimg: "images/post1.png",
      numComments: "24",
      numShares: "5",
      isLiked: false,
    ),
    Userpost(
      userimg: "images/person2.png",
      username: "Jane Smith",
      time: "3 hrs ago",
      postContent: "Loving the new cafe in town.",
      postimg: "images/post2.png",
      numComments: "18",
      numShares: "3",
      isLiked: true,
    ),
    Userpost(
      userimg: "images/person3.png",
      username: "Alice Johnson",
      time: "5 hrs ago",
      postContent: "Just finished a 5k run!",
      postimg: "images/post3.png",
      numComments: "30",
      numShares: "7",
      isLiked: false,
    ),
    Userpost(
      userimg: "images/person4.png",
      username: "Bob Brown",
      time: "1 day ago",
      postContent: "Check out my latest artwork.",
      postimg: "images/post4.png",
      numComments: "12",
      numShares: "2",
      isLiked: true,
    ),
  ];
  List<Friend> friendList = [
    Friend(img: "images/person1.png", name: "John"),
    Friend(img: "images/person2.png", name: "Jane"),
    Friend(img: "images/person3.png", name: "Alice"),
    Friend(img: "images/person4.png", name: "Bob"),
    Friend(img: "images/person5.png", name: "George"),
    Friend(img: "images/person6.png", name: "Hannah"),
  ];

  List<Usercomment> commentList = [
    Usercomment(
      commenterImg: "images/person2.png",
      commenterName: "Jane Smith",
      commentTime: "2 hrs ago",
      commentContent: "Looks fun!",
    ),
    Usercomment(
      commenterImg: "images/person3.png",
      commenterName: "Alice Johnson",
      commentTime: "1 hr ago",
      commentContent: "Wish I was there!",
    ),
    Usercomment(
      commenterImg: "images/person4.png",
      commenterName: "Bob Brown",
      commentTime: "30 mins ago",
      commentContent: "Great photo!",
    ),
  ];
  
  // Sort comments by time (oldest first) when the app starts
  UserData() {
    commentList.sort((a, b) => _parseTimeToMinutes(a.commentTime).compareTo(_parseTimeToMinutes(b.commentTime)));
  }
  
  // Helper method to convert time strings to minutes for comparison
  int _parseTimeToMinutes(String time) {
    if (time.contains('hr')) {
      return int.parse(time.split(' ')[0]) * 60;
    } else if (time.contains('min')) {
      return int.parse(time.split(' ')[0]);
    }
    return 0;
  }
  Account myUserAccount = Account(
    name: "Era Dumangcas",
    email: "e.dumangcas.549356@umindanao.edu.ph",
    img: "images/person7.png",
    numFollowers: "150",
    numPosts: "45",
    numFollowing: "200",
    numFriends: "180",
  );
}
