import 'package:flutter/material.dart';

import '../app_colors.dart';

Widget activityCard({
  required IconData icon,
  required String title,
  required String location,
  required String distance,
  required String participants,
  required Color color,
}) => appCard(
  padding: const EdgeInsets.all(14),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          iconBox(icon, color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: ink,
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 11),
      Row(
        children: [
          const Icon(Icons.location_on_outlined, color: forest, size: 16),
          const SizedBox(width: 4),
          Expanded(child: Text(location, style: const TextStyle(fontSize: 12))),
          Text(
            distance,
            style: const TextStyle(
              color: forest,
              fontWeight: FontWeight.w800,
              fontSize: 11,
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: pale,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          participants,
          style: const TextStyle(
            color: ink,
            fontWeight: FontWeight.w700,
            fontSize: 11,
          ),
        ),
      ),
    ],
  ),
);

Widget recentRow(
  IconData icon,
  String title,
  String weight,
  String subtitle,
  String points,
  Color color,
) => appCard(
  padding: const EdgeInsets.all(13),
  child: Row(
    children: [
      iconBox(icon, color),
      const SizedBox(width: 11),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Flexible(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  weight,
                  style: const TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
      if (points.isNotEmpty) ...[
        const SizedBox(width: 7),
        Text(
          points,
          style: const TextStyle(
            color: forest,
            fontWeight: FontWeight.w900,
            fontSize: 15,
          ),
        ),
      ],
    ],
  ),
);

Widget metricCard(IconData icon, String value, String label) => Container(
  height: 105,
  padding: const EdgeInsets.all(11),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(17),
    boxShadow: appShadow,
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      iconBox(icon, pale, size: 31),
      const Spacer(),
      Text(
        value,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: ink,
          fontWeight: FontWeight.w900,
          fontSize: 16,
        ),
      ),
      Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: muted, fontSize: 10),
      ),
    ],
  ),
);

Widget sectionTitle(String title, {String? action, VoidCallback? onTap}) => Row(
  children: [
    Expanded(
      child: Text(
        title,
        style: const TextStyle(
          color: ink,
          fontWeight: FontWeight.w900,
          fontSize: 17,
        ),
      ),
    ),
    if (action != null)
      InkWell(
        onTap: onTap,
        child: Text(
          action,
          style: const TextStyle(
            color: forest,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
  ],
);

Widget iconBox(IconData icon, Color background, {double size = 42}) =>
    Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * .31),
      ),
      child: Icon(icon, color: forest, size: size * .55),
    );

Widget appCard({
  required Widget child,
  EdgeInsets padding = const EdgeInsets.all(16),
}) => Container(
  padding: padding,
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(17),
    boxShadow: appShadow,
  ),
  child: child,
);

Widget appPill(String label, Color color) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
  decoration: BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(20),
  ),
  child: Text(
    label,
    style: const TextStyle(
      color: forest,
      fontSize: 10,
      fontWeight: FontWeight.w800,
    ),
  ),
);

Widget compositionRow(String name, String amount, Color color) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 8),
  child: Row(
    children: [
      Icon(Icons.circle, color: color, size: 10),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          name,
          style: const TextStyle(
            color: ink,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
      Text(
        amount,
        style: const TextStyle(color: forest, fontWeight: FontWeight.w900),
      ),
    ],
  ),
);

void showAppMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
}
