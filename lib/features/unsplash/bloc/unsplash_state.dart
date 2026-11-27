import '../models/unsplash_photo.dart';

enum UnsplashStatus { initial, loading, success, empty, failure }

class UnsplashState {
  final UnsplashStatus status;
  final List<UnsplashPhoto> photos;
  final String errorMessage;

  const UnsplashState({
    this.status = UnsplashStatus.initial,
    this.photos = const [],
    this.errorMessage = '',
  });
}
