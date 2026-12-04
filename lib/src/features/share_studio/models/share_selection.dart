import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';

enum ShareAction { image, text, save, copy }

typedef ShareSelection = (ShareAction, LyricCardFormat?);
