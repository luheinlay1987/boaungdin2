import 'package:flutter/material.dart';
import '../theme/brand_theme.dart';

class SectionHeading extends StatelessWidget {
  final String eyebrow, title, subtitle;
  const SectionHeading({
    super.key, required this.eyebrow, required this.title, required this.subtitle,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(eyebrow.toUpperCase(), style: const TextStyle(
        color: BrandTheme.cyan, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.w800,
      )),
      const SizedBox(height: 10),
      Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800, height: 1.15,
      )),
      const SizedBox(height: 12),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Text(subtitle, style: const TextStyle(
          color: BrandTheme.muted, height: 1.75, fontSize: 15,
        )),
      ),
    ],
  );
}
