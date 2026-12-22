import 'package:flutter_tts/flutter_tts.dart';

/// English pronunciation via the device text-to-speech engine.
class TtsService {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;

  Future<bool> _init() async {
    if (_ready) return true;
    try {
      await _tts.setLanguage('en-US');
      await _tts.setPitch(1.0);
      _ready = true;
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Returns false when TTS is unavailable so the UI can say so honestly.
  Future<bool> speak(String text, {double rate = 0.45}) async {
    if (text.trim().isEmpty) return false;
    if (!await _init()) return false;
    try {
      await _tts.setSpeechRate(rate);
      await _tts.stop();
      final result = await _tts.speak(text);
      return result == 1;
    } catch (_) {
      return false;
    }
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
