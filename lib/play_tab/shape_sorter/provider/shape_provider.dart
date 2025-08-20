// shape_sorter_provider.dart
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class ShapeSorterProvider with ChangeNotifier {

  final AudioPlayer _backgroundPlayer = AudioPlayer();
  final AudioPlayer _sfxPlayer = AudioPlayer();
  bool _isSoundOn = true;
  bool _isBackgroundPlaying = false;

  bool get isSoundOn => _isSoundOn;

  Future<void> initSound() async {
    await _backgroundPlayer.setReleaseMode(ReleaseMode.loop);
    await _playBackgroundSound();
  }

  Future<void> _playBackgroundSound() async {
    if (_isSoundOn && !_isBackgroundPlaying) {
      await _backgroundPlayer.play(AssetSource('sounds/gameSound.mp3'));
      _isBackgroundPlaying = true;
    }
  }

  Future<void> toggleSound() async {
    _isSoundOn = !_isSoundOn;

    if (_isSoundOn) {
      await _playBackgroundSound();
    } else {
      await _backgroundPlayer.stop();
      _isBackgroundPlaying = false;
    }
    notifyListeners();
  }

  Future<void> stopSound() async {
    await _backgroundPlayer.stop();
    _isBackgroundPlaying = false;
  }

  // Play success sound effect
  Future<void> playSuccess() async {
    if (_isSoundOn) {
      await _sfxPlayer.play(AssetSource('sounds/correctanswer.mp3'));
    }
  }

  // Play failure sound effect
  Future<void> playFailure() async {
    if (_isSoundOn) {
      await _sfxPlayer.play(AssetSource('sounds/wronganswer.mp3'));
    }
  }

  @override
  void dispose() {
    _backgroundPlayer.dispose();
    _sfxPlayer.dispose();
    super.dispose();
  }
}
