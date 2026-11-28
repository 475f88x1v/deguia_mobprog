import 'package:material_ui/material_ui.dart';
import 'package:deguia_mobprog/widgets/newsfeed_card.dart';

class _PostData {
  final String userName;
  final String? userAvatar;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imagePath;

  const _PostData({
    required this.userName,
    this.userAvatar,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imagePath,
  });
}

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<_PostData> _posts = [
    _PostData(
      userName: 'Steve Rogers',
      userAvatar: 'assets/images/steve_rogers.jpg',
      postContent: 'I can do this all day! #AvengersAssemble',
      date: '2 hours ago',
      numOfLikes: 10,
      imagePath: null,
    ),
    _PostData(
      userName: 'Tony Stark',
      userAvatar: 'assets/images/tony_stark.jpg',
      postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
      date: 'December 1, 2023',
      numOfLikes: 3000,
      imagePath: 'assets/images/iron_man.jpg',
    ),
    _PostData(
      userName: 'Natasha Romanoff',
      userAvatar: null,
      postContent: 'Nothing lasts forever. Ready for the next mission.',
      date: 'November 28, 2026',
      numOfLikes: 540,
      imagePath: null,
    ),
    _PostData(
      userName: 'Bruce Banner',
      userAvatar: null,
      postContent:
          'Late night lab tests finally showing promising gamma readings.',
      date: 'November 27, 2026',
      numOfLikes: 415,
      imagePath: 'assets/images/hulk.jpeg',
    ),
    _PostData(
      userName: 'Thor Odinson',
      userAvatar: null,
      postContent: 'Another glorious morning in New Asgard! Bring me coffee.',
      date: 'November 26, 2026',
      numOfLikes: 980,
      imagePath: null,
    ),
    _PostData(
      userName: 'Clint Barton',
      userAvatar: null,
      postContent: 'Never missed a shot yet. Weekend archery practice.',
      date: 'November 25, 2026',
      numOfLikes: 312,
      imagePath: null,
    ),
    _PostData(
      userName: 'Wanda Maximoff',
      userAvatar: null,
      postContent: 'Quiet evenings are underrated.',
      date: 'November 24, 2026',
      numOfLikes: 875,
      imagePath: null,
    ),
    _PostData(
      userName: 'Peter Parker',
      userAvatar: null,
      postContent: 'Just finished patrolling Queens before my 8 AM class!',
      date: 'November 23, 2026',
      numOfLikes: 1420,
      imagePath: 'assets/images/spiderman.jpeg',
    ),
    _PostData(
      userName: 'Stephen Strange',
      userAvatar: null,
      postContent: 'Time is a flat circle—especially during debugging.',
      date: 'November 22, 2026',
      numOfLikes: 650,
      imagePath: null,
    ),
    _PostData(
      userName: "T'Challa",
      userAvatar: null,
      postContent:
          'Innovation and tradition moving forward together. #WakandaForever',
      date: 'November 21, 2026',
      numOfLikes: 2450,
      imagePath: 'assets/images/wakanda.jpeg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsfeedCard(
          userName: post.userName,
          userAvatar: post.userAvatar,
          postContent: post.postContent,
          date: post.date,
          numOfLikes: post.numOfLikes,
          imagePath: post.imagePath,
        );
      },
    );
  }
}
