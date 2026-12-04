import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/controllers/language_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final languageProvider = NotifierProvider<LanguageController, AppLocale>(
  LanguageController.new,
);
