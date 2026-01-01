import 'dart:developer' as developer;

class VideoModel {
  final String videoId;
  final String title;
  final String author;
  final String thumbnailUrl;
  final Duration duration;
  final String channelId;
  final String description;

  VideoModel({
    required this.videoId,
    required this.title,
    required this.author,
    required this.thumbnailUrl,
    required this.duration,
    required this.channelId,
    this.description = '',
  });

  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '$minutes:${seconds.toString().padLeft(2, '0')}';
    }
  }

  factory VideoModel.fromYoutubeVideo(dynamic video) {
    developer.log('🔄 Start converting video data', name: 'VideoModel');
    developer.log('📦 Video type: ${video.runtimeType}', name: 'VideoModel');

    try {
      final videoId = video.id.value;
      final title = video.title;
      final author = video.author;
      final thumbnailUrl = video.thumbnails.mediumResUrl;
      final duration = video.duration ?? Duration.zero;
      final channelId = video.channelId.value;
      final description = video.description;

      developer.log('✅ Video conversion successful: $title', name: 'VideoModel');

      return VideoModel(
        videoId: videoId,
        title: title,
        author: author,
        thumbnailUrl: thumbnailUrl,
        duration: duration,
        channelId: channelId,
        description: description,
      );
    } catch (e, stackTrace) {
      developer.log('❌ Video conversion failed', name: 'VideoModel', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  @override
  String toString() {
    return 'VideoModel(title: $title, author: $author, duration: $formattedDuration)';
  }
}
