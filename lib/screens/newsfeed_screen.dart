import 'package:flutter/material.dart';
import 'package:deguia_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Steve Rogers',
          userAvatar: 'assets/images/steve_rogers.jpg',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
        ),

        NewsfeedCard(
          userName: 'Tony Stark',
          userAvatar: 'assets/images/tony_stark.jpg',
          postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          imagePath: 'assets/images/iron_man.jpg',
        ),
      ],
    );
  }
}
