import 'package:material_ui/material_ui.dart';

/// Shared corner sizes; screens should inherit component shapes from ThemeData.
abstract final class AppShapes {
  static const field = BorderRadius.all(Radius.circular(14));
  static const songTile = BorderRadius.all(Radius.circular(14));
  static const controlGroup = BorderRadius.all(Radius.circular(20));
  static const card = BorderRadius.all(Radius.circular(16));
  static const button = BorderRadius.all(Radius.circular(13));
  static const sheet = BorderRadius.vertical(top: Radius.circular(28));
  static const toast = BorderRadius.all(Radius.circular(12));
  static const small = BorderRadius.all(Radius.circular(10));
}
