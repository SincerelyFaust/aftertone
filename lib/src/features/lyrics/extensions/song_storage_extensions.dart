import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';

extension SongMetadataStorage on SongMetadata {
  StoredSong get stored => StoredSong(
    id: id,
    trackName: trackName,
    artistName: artistName,
    albumName: albumName,
  );
}

extension StoredSongMetadata on StoredSong {
  SongMetadata get metadata => SongMetadata(
    id: id,
    trackName: trackName,
    artistName: artistName,
    albumName: albumName,
  );
}
