import 'package:material_ui/material_ui.dart';

/// Section title used across collection, detail and editor screens.
class AppSectionHeading extends StatelessWidget {
  const new(this.title, {super.key, this.subtitle, this.accent = false});

  final String title;
  final String? subtitle;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
        ],
      ],
    );
    if (!accent) return text;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 4,
          height: 35,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.tertiary,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(child: text),
      ],
    );
  }
}
