class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  bool isMuted = false;

  void toggleMute() {
    isMuted = !isMuted;
  }

  Future<void> playTapSound() async {
    if (isMuted) return;
    // In a real app we'd load an asset like:
    // await _player.play(AssetSource('sounds/tap.mp3'));
    // Since we don't have asset files, we'll gracefully catch if used or just skip.
  }

  Future<void> playEncryptSound() async {
    if (isMuted) return;
    // await _player.play(AssetSource('sounds/glitch.mp3'));
  }
}
