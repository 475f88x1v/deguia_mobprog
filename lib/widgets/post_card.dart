import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:deguia_mobprog/constant.dart';
import 'package:deguia_mobprog/screens/detail_screen.dart';
import 'package:deguia_mobprog/widgets/action_button.dart';
import 'package:deguia_mobprog/widgets/custom_text.dart';
import 'package:deguia_mobprog/widgets/post_image.dart';
import 'package:deguia_mobprog/widgets/user_avatar.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String? avatarImage;
  final String? currentUserAvatar;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imagePath;

  const PostCard({
    super.key,
    required this.userName,
    this.avatarImage,
    this.currentUserAvatar,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imagePath,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likeCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: widget.userName,
              postContent: widget.postContent,
              date: widget.date,
              numOfLikes: _likeCount,
              imageUrl: widget.imagePath ?? '',
              profileImageUrl: widget.avatarImage ?? '',
            ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.all(screenUtilSp),
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  UserAvatar(
                    avatarPath: widget.avatarImage,
                    userName: widget.userName,
                  ),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              PostImage(imagePath: widget.imagePath),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ActionButton(
                    icon: _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    iconColor: _isLiked ? fbPrimary : fbDarkPrimary,
                    textColor: _isLiked ? fbPrimary : fbDarkPrimary,
                    label: _likeCount.toString(),
                    onPressed: _toggleLike,
                  ),
                  ActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                  ActionButton(
                    icon: Icons.redo,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              Row(
                children: [
                  UserAvatar(
                    avatarPath: widget.currentUserAvatar,
                    userName: 'Zyrell',
                    radius: ScreenUtil().setSp(13),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: ScreenUtil().setWidth(10)),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(28),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(
                          ScreenUtil().setSp(14),
                        ),
                      ),
                      child: CustomText(
                        text: "Write a comment...",
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: "View all comments",
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
