import 'package:audioplayers/audioplayers.dart';

class AudioService {
  AudioService._();
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> tap() async {
    try {
      await _player.play(AssetSource('audio/tap.mp3'));
    } catch (_) {}
  }
}
