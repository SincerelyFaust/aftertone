import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/providers/theme_mode_provider.dart';
import 'package:aftertone/src/navigation/app_router.dart';
import 'package:aftertone/src/theme/aftertone_theme.dart';
import 'package:aftertone/src/widgets/app_loading_host.dart';
import 'package:aftertone/src/widgets/app_toast_host.dart';
import 'package:aftertone/src/widgets/updates/update_check_host.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class AftertoneApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    title: 'Aftertone',
    debugShowCheckedModeBanner: false,
    routerConfig: appRouter,
    builder: (context, child) => UpdateCheckHost(
      navigatorKey: appNavigatorKey,
      child: AppLoadingHost(
        child: AppToastHost(child: child ?? const SizedBox.shrink()),
      ),
    ),
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    locale: TranslationProvider.of(context).flutterLocale,
    supportedLocales: AppLocaleUtils.supportedLocales,
    theme: AftertoneTheme.light,
    darkTheme: AftertoneTheme.dark,
    themeMode: ref.watch(themeModeProvider),
  );
}
