import 'package:aftertone/src/features/search/controllers/search_history_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchHistoryProvider =
    AsyncNotifierProvider<SearchHistoryController, List<String>>(
      SearchHistoryController.new,
    );
