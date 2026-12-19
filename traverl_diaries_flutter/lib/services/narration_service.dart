import 'package:flutter_tts/flutter_tts.dart';
import 'package:traverl_diaries_client/traverl_diaries_client.dart';

class NarrationService {
  final FlutterTts _tts = FlutterTts();

  String _localeFor(LanguageCode lang) => switch (lang) {
        LanguageCode.en => 'en-IN',
        LanguageCode.te => 'te-IN',
        LanguageCode.hi => 'hi-IN',
      };

  Future<bool> isLanguageSupported(LanguageCode lang) async {
    try {
      final result = await _tts.isLanguageAvailable(_localeFor(lang));
      return result == true || result == 1;
    } catch (_) {
      return false;
    }
  }

  Future<void> speak(String text, LanguageCode lang) async {
    final locale = _localeFor(lang);
    await _tts.setLanguage(locale);
    await _tts.setSpeechRate(0.48);
    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _tts.stop();
  }

  void dispose() {
    _tts.stop();
  }
}
