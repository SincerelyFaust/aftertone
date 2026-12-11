import 'package:aftertone/src/features/library/controllers/library_controller.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final libraryProvider = StreamNotifierProvider<LibraryController, LibraryData>(
  LibraryController.new,
);
