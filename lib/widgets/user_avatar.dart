import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deguia_mobprog/constant.dart';
import 'package:deguia_mobprog/widgets/custom_text.dart';

class UserAvatar extends StatelessWidget {
  final String? avatarPath;
  final String userName;
  final double? radius;

  const UserAvatar({
    super.key,
    this.avatarPath,
    required this.userName,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final double avatarRadius = radius ?? ScreenUtil().setSp(18);
    final bool hasAvatar = avatarPath != null && avatarPath!.trim().isNotEmpty;

    return CircleAvatar(
      radius: avatarRadius,
      backgroundColor: fbLightPrimary,
      backgroundImage: hasAvatar
          ? (avatarPath!.startsWith('http')
                ? NetworkImage(avatarPath!)
                : AssetImage(avatarPath!) as ImageProvider)
          : null,
      child: !hasAvatar
          ? CustomText(
              text: userName.isNotEmpty ? userName[0].toUpperCase() : '?',
              fontSize: avatarRadius * 0.85,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            )
          : null,
    );
  }
}
