import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart';

class _NotifData {
  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final String imageUrl;
  final String date;
  final int numOfLikes;

  const _NotifData({
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.imageUrl = '',
    this.date = 'Just now',
    this.numOfLikes = 0,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const List<_NotifData> _notifications = [
    _NotifData(
      name: 'Tony Stark',
      post: 'Avengers Tech',
      description: 'liked your post.',
      avatarImage: 'assets/images/tony_stark.jpg',
      imageUrl: 'assets/images/avengers_tech.png',
      date: '2h ago',
      numOfLikes: 120,
    ),
    _NotifData(
      name: 'Steve Rogers',
      post: 'Morning Run',
      description: 'commented on your photo.',
      avatarImage: 'assets/images/steve_rogers.jpg',
      imageUrl: 'assets/images/morning_run.jpg',
      date: '3h ago',
      numOfLikes: 85,
    ),
    _NotifData(
      name: 'Natasha Romanoff',
      post: 'Mission Briefing',
      description: 'shared your post.',
    ),
    _NotifData(
      name: 'Bruce Banner',
      post: 'Gamma Research',
      description: 'liked your comment.',
      date: '5h ago',
      numOfLikes: 64,
    ),
    _NotifData(
      name: 'Thor Odinson',
      post: 'New Asgard',
      description: 'mentioned you in a post.',
    ),
    _NotifData(
      name: 'Clint Barton',
      post: 'Archery Range',
      description: 'liked your post.',
    ),
    _NotifData(
      name: 'Wanda Maximoff',
      post: 'Westview',
      description: 'reacted ❤️ to your post.',
    ),
    _NotifData(
      name: 'Peter Parker',
      post: 'Queens Patrol',
      description: 'commented: "Awesome!"',
      imageUrl: 'assets/images/spiderman.jpeg',
      date: '6h ago',
      numOfLikes: 98,
    ),
    _NotifData(
      name: 'Stephen Strange',
      post: 'Sanctum Sanctorum',
      description: 'liked your post.',
    ),
    _NotifData(
      name: "T'Challa",
      post: 'Wakanda Tech',
      description: 'shared your post.',
      imageUrl: 'assets/images/wakanda.jpeg',
      date: '1d ago',
      numOfLikes: 150,
    ),
    _NotifData(
      name: 'Shuri',
      post: 'Lab Updates',
      description: 'commented on your post.',
    ),
    _NotifData(
      name: 'Sam Wilson',
      post: 'Flight Training',
      description: 'liked your photo.',
    ),
    _NotifData(
      name: 'Bucky Barnes',
      post: 'Brooklyn',
      description: 'liked your post.',
    ),
    _NotifData(
      name: 'Scott Lang',
      post: 'San Francisco',
      description: 'reacted 😂 to your post.',
    ),
    _NotifData(
      name: 'Hope van Dyne',
      post: 'Pym Tech',
      description: 'liked your comment.',
    ),
    _NotifData(
      name: 'Carol Danvers',
      post: 'Cosmos',
      description: 'mentioned you in a comment.',
    ),
    _NotifData(
      name: 'Nick Fury',
      post: 'SHIELD HQ',
      description: 'liked your post.',
    ),
    _NotifData(
      name: 'Maria Hill',
      post: 'Ops Update',
      description: 'shared your post.',
    ),
    _NotifData(
      name: 'Vision',
      post: 'Philosophy Notes',
      description: 'commented on your post.',
    ),
    _NotifData(
      name: 'Loki Laufeyson',
      post: 'TVA',
      description: 'reacted 😆 to your post.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final notif = _notifications[index];
          return CustomInfo(
            name: notif.name,
            post: notif.post,
            description: notif.description,
            avatarImage: notif.avatarImage,
            imageUrl: notif.imageUrl,
            date: notif.date,
            numOfLikes: notif.numOfLikes,
          );
        },
      ),
    );
  }
}
