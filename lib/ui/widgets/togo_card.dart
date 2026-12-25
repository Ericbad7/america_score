import 'package:flutter/material.dart';
import '../theme/togo_styles.dart';

class TogoCard extends StatelessWidget {
  final Widget child;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final String? title;

  const TogoCard({
    super.key,
    required this.child,
    this.borderColor,
    this.padding,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Text(title!.toUpperCase(), style: TogoStyles.sectionTitleStyle),
          ),
        ],
        Container(
          padding: padding ?? const EdgeInsets.all(20),
          decoration: TogoStyles.cardDecoration(borderColor: borderColor),
          child: child,
        ),
      ],
    );
  }
}
