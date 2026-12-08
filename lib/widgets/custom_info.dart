import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constant.dart';
import '../screens/detail_screen.dart';
import '../widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  ImageProvider? _resolveImage(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final imageProvider = _resolveImage(avatarImage);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          (atProfiles)
              ? debugPrint('Navigating to profile of $name')
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: post,
                      date: date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: avatarImage ?? '',
                    ),
                  ),
                );
        },
        child: Container(
          padding: EdgeInsets.all(ScreenUtil().setSp(15)),
          child: Row(
            children: [
              CircleAvatar(
                radius: ScreenUtil().setSp(25),
                backgroundImage: imageProvider,
                child: imageProvider == null ? const Icon(Icons.person) : null,
              ),
              SizedBox(width: ScreenUtil().setSp(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: name,
                      fontSize: ScreenUtil().setSp(20),
                      color: fbDarkPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                    CustomText(
                      text: 'Posted: $post',
                      fontSize: ScreenUtil().setSp(13),
                      color: fbDarkPrimary,
                    ),
                    CustomText(
                      text: description,
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                      fontStyle: FontStyle.italic,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),
      ),
    );
  }
}
