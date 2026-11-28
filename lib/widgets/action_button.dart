import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:deguia_mobprog/constant.dart';
import 'package:deguia_mobprog/widgets/custom_text.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;
  final Color? textColor;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.iconColor,
    this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        color: iconColor ?? fbDarkPrimary,
        size: ScreenUtil().setSp(16),
      ),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: textColor ?? fbDarkPrimary,
      ),
    );
  }
}
