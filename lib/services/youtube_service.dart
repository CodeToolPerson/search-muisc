import 'dart:developer' as developer;
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import '../models/video_model.dart';

class YouTubeService {
  final YoutubeExplode _yt = YoutubeExplode();

  Future<List<VideoModel>> searchVideos(String query, {int maxResults = 20}) async {
    try {
      final searchResults = await _yt.search.search(query);

      final videos = <VideoModel>[];

      var count = 0;

      for (final video in searchResults) {
        if (count >= maxResults) {
          break;
        }

        try {
          final videoModel = VideoModel.fromYoutubeVideo(video);
          videos.add(videoModel);
          count++;
        } catch (e) {
          developer.log('⚠️ Video conversion failed: $e', name: 'YouTubeService');
        }
      }

      return videos;
    } catch (e, stackTrace) {
      developer.log('❌ Search failed.', name: 'YouTubeService', error: e, stackTrace: stackTrace);
      throw Exception('Search failed.: $e');
    }
  }

  Future<VideoModel> getVideoById(String videoId) async {
    try {
      final video = await _yt.videos.get(videoId);
      return VideoModel.fromYoutubeVideo(video);
    } catch (e) {
      throw Exception('Failed to retrieve video details: $e');
    }
  }

  void dispose() {
    _yt.close();
  }
}
