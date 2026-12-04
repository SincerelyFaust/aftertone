/// Shared dimensions for preview, export and destination labels.
enum LyricCardFormat {
  square(360),
  portrait(450),
  story(640);

  new(this.logicalHeight);

  static const double logicalWidth = 360;
  static const double exportScale = 3;

  final double logicalHeight;

  double get aspectRatio => logicalWidth / logicalHeight;

  int get exportWidth => (logicalWidth * exportScale).round();
  int get exportHeight => (logicalHeight * exportScale).round();
}
