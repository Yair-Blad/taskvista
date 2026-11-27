import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/unsplash_service.dart';
import 'unsplash_state.dart';

class UnsplashCubit extends Cubit<UnsplashState> {
  final UnsplashService _service;

  UnsplashCubit({UnsplashService? service})
    : _service = service ?? UnsplashService(),
      super(const UnsplashState());

  Future<void> searchPhotos(String query) async {
    if (query.trim().isEmpty) {
      emit(const UnsplashState());
      return;
    }

    emit(const UnsplashState(status: UnsplashStatus.loading));

    try {
      final photos = await _service.searchPhotos(query);

      if (photos.isEmpty) {
        emit(const UnsplashState(status: UnsplashStatus.empty));
        return;
      }

      emit(UnsplashState(status: UnsplashStatus.success, photos: photos));
    } catch (error) {
      emit(
        UnsplashState(
          status: UnsplashStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
