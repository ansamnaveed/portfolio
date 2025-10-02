import 'package:flutter/material.dart';
import 'package:portfolio/helpers/app_txt.dart';

class ExploreTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color iconColor;
  final IconData icon;
  final GestureTapCallback onTap;
  const ExploreTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          color: Colors.black,
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor,
                borderRadius: BorderRadius.circular(3),
              ),
              child: Icon(icon, size: 20),
            ),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(title, weight: FontWeight.bold),
                AppText(subtitle, size: 12, color: Colors.white54),
              ],
            ),
            Spacer(),
            Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
