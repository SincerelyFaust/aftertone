import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/lyrics/widgets/lyrics_skeletons.dart';
import 'package:aftertone/src/navigation/main_navigation_shell.dart';
import 'package:aftertone/src/widgets/app_scroll_edge_fade.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:aftertone/src/widgets/app_skeleton.dart';
import 'package:material_ui/material_ui.dart';

class LibrarySkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => AppScrollEdgeFade(
    child: ListView(
      physics: const ScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        mainNavigationBottomPadding(context),
      ),
      children: [
        AppSectionHeading(context.t.lyrics.saved),
        const SizedBox(height: 10),
        const SongListSkeleton(count: 3),
        const SizedBox(height: 28),
        AppSectionHeading(context.t.lyrics.savedLines),
        const SizedBox(height: 12),
        const AppSkeleton(
          child: Column(
            children: [
              _SavedLinesSkeleton(),
              SizedBox(height: 12),
              _SavedLinesSkeleton(),
            ],
          ),
        ),
      ],
    ),
  );
}

class _SavedLinesSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Card(
    color: Theme.of(context).colorScheme.surfaceContainerLow,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    child: const Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSkeletonBlock(width: 32, height: 32),
          SizedBox(height: 14),
          AppSkeletonLine(fraction: 0.92, height: 20),
          SizedBox(height: 10),
          AppSkeletonLine(fraction: 0.68, height: 20),
          SizedBox(height: 22),
          Row(
            children: [
              AppSkeletonBlock(width: 40, height: 40, radius: 12),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSkeletonLine(fraction: 0.66),
                    SizedBox(height: 7),
                    AppSkeletonLine(fraction: 0.48, height: 12),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 14),
          Divider(),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppSkeletonBlock(width: 94, height: 18),
              AppSkeletonBlock(width: 24, height: 24),
            ],
          ),
        ],
      ),
    ),
  );
}
