import 'package:aftertone/src/widgets/app_skeleton.dart';
import 'package:material_ui/material_ui.dart';

class HomeLibrarySkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => const AppSkeleton(
    child: Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                AppSkeletonBlock(width: 24, height: 24),
                SizedBox(width: 10),
                Expanded(child: AppSkeletonLine(fraction: 0.38, height: 18)),
                AppSkeletonBlock(width: 24, height: 24),
              ],
            ),
            SizedBox(height: 14),
            Divider(),
            SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: _LibraryCountSkeleton()),
                SizedBox(width: 12),
                Expanded(child: _LibraryCountSkeleton()),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _LibraryCountSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          AppSkeletonBlock(width: 38, height: 38, radius: 10),
          SizedBox(width: 10),
          AppSkeletonBlock(width: 30, height: 24),
        ],
      ),
      SizedBox(height: 6),
      AppSkeletonLine(fraction: 0.55, height: 12),
    ],
  );
}
