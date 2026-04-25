import 'package:flutter/material.dart';
import 'package:perplexity_clone/theme/colors.dart';

class SideBarButton extends StatelessWidget {
  final bool isCollapsed;
  final IconData icon;
  final String text;
  const SideBarButton({
    super.key,
    required this.isCollapsed,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          isCollapsed
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.symmetric(
            vertical: 10,
            horizontal: isCollapsed ? 0 : 10,
          ),
          child: Icon(icon, size: 25, color: AppColors.iconGrey),
        ),
        isCollapsed
            ? const SizedBox()
            : Text(
              text,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
      ],
    );
  }
}
