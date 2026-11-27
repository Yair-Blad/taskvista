import 'package:dio/dio.dart';

import '../models/unsplash_photo.dart';

class UnsplashService {
  static const String _accessKey = String.fromEnvironment(
    'UNSPLASH_ACCESS_KEY',
  );

  static const String _baseUrl = 'https://api.unsplash.com';

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Accept-Version': 'v1'},
    ),
  );

  Future<List<UnsplashPhoto>> searchPhotos(String query) async {
    if (_accessKey.isEmpty) {
      throw Exception('No se configuró el Access Key de Unsplash.');
    }

    if (query.trim().isEmpty) {
      return [];
    }

    try {
      final response = await _dio.get(
        '/search/photos',
        queryParameters: {
          'query': query.trim(),
          'page': 1,
          'per_page': 20,
          'content_filter': 'high',
        },
        options: Options(headers: {'Authorization': 'Client-ID $_accessKey'}),
      );

      final results = response.data['results'] as List<dynamic>;

      return results.map((photo) {
        return UnsplashPhoto.fromJson(photo as Map<String, dynamic>);
      }).toList();
    } on DioException catch (error) {
      throw Exception('Error al consultar Unsplash: ${error.message}');
    }
  }
}
