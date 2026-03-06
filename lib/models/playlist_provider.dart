import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'song.dart';

class PlaylistProvider extends ChangeNotifier {
  // Lista de canciones
  final List<Song> _playlist = [
    Song(
      songName: "Quavo",
      artistName: "Duki, Ysy A",
      albumArtImagePath: "assets/images/img1.png",
      audioPath: "audio/song1.mp3",
    ),
    Song(
      songName: "Sensualidad",
      artistName: "Bad Bunny",
      albumArtImagePath: "assets/images/img2.png",
      audioPath: "audio/song2.mp3",
    ),
    Song(
      songName: "Ñeris",
      artistName: "Desagradecidos",
      albumArtImagePath: "assets/images/img3.png",
      audioPath: "audio/song3.mp3",
    ),
  ];

  int? _currentSongIndex;

  // Reproductor de audio
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Variables de duración
  Duration _currentDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;

  bool _isPlaying = false;

  // Constructor
  PlaylistProvider() {
    listenToDuration();
  }

  // Getters
  List<Song> get playlist => _playlist;
  int? get currentSongIndex => _currentSongIndex;
  bool get isPlaying => _isPlaying;
  Duration get currentDuration => _currentDuration;
  Duration get totalDuration => _totalDuration;

  // Setter para cambiar de canción
  set currentSongIndex(int? newIndex) {
    _currentSongIndex = newIndex;
    if (newIndex != null) {
      play();
    }
    notifyListeners();
  }

  // Métodos de control
  void play() async {
    final String path = _playlist[_currentSongIndex!].audioPath;
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(path));
    _isPlaying = true;
    notifyListeners();
  }

  void pause() async {
    await _audioPlayer.pause();
    _isPlaying = false;
    notifyListeners();
  }

  void resume() async {
    await _audioPlayer.resume();
    _isPlaying = true;
    notifyListeners();
  }

  void pauseOrResume() async {
    if (_isPlaying) {
      pause();
    } else {
      resume();
    }
  }

  void seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  void playNextSong() {
    if (_currentSongIndex == _playlist.length - 1) {
      currentSongIndex = 0;
    } else {
      currentSongIndex = _currentSongIndex! + 1;
    }
  }

  void playPreviousSong() async {
    if (_currentDuration.inSeconds < 3) {
      seek(Duration.zero);
    } else {
      if (_currentSongIndex! > 0) {
        currentSongIndex = _currentSongIndex! - 1;
      } else {
        currentSongIndex = _playlist.length - 1;
      }
    }
  }

  // Listeners de eventos
  void listenToDuration() {
    _audioPlayer.onDurationChanged.listen((newDuration) {
      _totalDuration = newDuration;
      notifyListeners();
    });

    _audioPlayer.onPositionChanged.listen((newPosition) {
      _currentDuration = newPosition;
      notifyListeners();
    });

    _audioPlayer.onPlayerComplete.listen((event) {
      playNextSong();
    });
  }
}