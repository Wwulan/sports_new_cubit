import 'package:dio/dio.dart';
import '../models/news_model.dart';

/// Network subsystem orchestrating remote HTTP GET transfers for sports publication feeds.
class NewsService {
  final Dio _dio = Dio();
  final String _endpoint = "https://fakenews.squirro.com/news/sport";

  /// Dispatches a retrieval matrix to parse clean lists of NewsModels.
  Future<List<NewsModel>> fetchSportsNews() async {
    try {
      final response = await _dio.get(_endpoint);
      
      if (response.statusCode == 200) {
        // 🌟 FIX: API ini mengirim data langsung berbentuk List, atau kadang Map jika server eror.
        // Kita handle kedua kondisinya dengan aman di sini.
        List<dynamic> rawData = [];
        
        if (response.data is List) {
          rawData = response.data;
        } else if (response.data is Map) {
          rawData = response.data['articles'] ?? response.data['news'] ?? [];
        }
            
        return rawData.map((json) => NewsModel.fromJson(json)).toList();
      } else {
        throw Exception("Server connection anomaly with status: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Failed to sync with global sports repository pipeline: $e");
    }
  }
}