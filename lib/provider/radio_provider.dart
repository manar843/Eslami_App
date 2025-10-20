import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class RadioProvider extends ChangeNotifier {
  String? currentPlayingUrl;
  bool isPlaying = false;
  double currentVolume = 1.0;
  AudioPlayer audioPlayer = AudioPlayer();

  List<int> favList = [];

  // تشغيل أو إيقاف
  Future<void> play(String url) async {
    if (currentPlayingUrl == url) {
      // لو بيشغل نفس المحطة → نبدّل بين Play و Pause
      if (isPlaying) {
        await audioPlayer.pause();
      } else {
        await audioPlayer.resume();
      }
      isPlaying = !isPlaying;
    } else {
      // لو محطة جديدة
      await audioPlayer.stop();
      currentPlayingUrl = url;
      await audioPlayer.play(UrlSource(url), volume: currentVolume);
      isPlaying = true;
    }
    notifyListeners();
  }

  // إيقاف كامل
  Future<void> stop() async {
    await audioPlayer.stop();
    currentPlayingUrl = null;
    isPlaying = false;
    notifyListeners();
  }

  // كتم أو فتح الصوت
  Future<void> toggleVolume() async {
    if (currentVolume > 0) {
      currentVolume = 0;
    } else {
      currentVolume = 1.0;
    }
    await audioPlayer.setVolume(currentVolume);
    notifyListeners();
  }

  // إدارة الفيفوريت
  void toggleFavorite(int index) {
    if (favList.contains(index)) {
      favList.remove(index);
    } else {
      favList.add(index);
    }
    notifyListeners();
  }
}
