import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:taskvista/features/unsplash/bloc/unsplash_cubit.dart';
import 'package:taskvista/features/unsplash/bloc/unsplash_state.dart';
import 'package:taskvista/features/unsplash/models/unsplash_photo.dart';
import 'package:taskvista/features/unsplash/services/unsplash_service.dart';

class FakeUnsplashService extends UnsplashService {
  FakeUnsplashService(this.handler);

  final Future<List<UnsplashPhoto>> Function(String query) handler;

  int calls = 0;

  @override
  Future<List<UnsplashPhoto>> searchPhotos(String query) {
    calls++;
    return handler(query);
  }
}

UnsplashPhoto createPhoto() {
  return const UnsplashPhoto(
    id: 'photo-1',
    description: 'Paisaje de montaña',
    smallUrl: 'https://example.com/small.jpg',
    regularUrl: 'https://example.com/regular.jpg',
    photographerName: 'Fotógrafo',
    photographerUrl: 'https://example.com/photographer',
    photoPageUrl: 'https://example.com/photo',
  );
}

void main() {
  late FakeUnsplashService service;
  late UnsplashCubit cubit;

  final cubits = <UnsplashCubit>[];

  UnsplashCubit createCubit(FakeUnsplashService service) {
    final instance = UnsplashCubit(service: service);
    cubits.add(instance);
    return instance;
  }

  setUp(() {
    service = FakeUnsplashService((query) async => []);
    cubit = createCubit(service);
  });

  tearDown(() async {
    for (final instance in cubits) {
      await instance.close();
    }
    cubits.clear();
  });

  group('UnsplashCubit', () {
    test('inicia con estado inicial', () {
      expect(cubit.state.status, UnsplashStatus.initial);
      expect(cubit.state.photos, isEmpty);
    });

    test('no realiza búsquedas con una consulta vacía', () async {
      await cubit.searchPhotos('   ');

      expect(cubit.state.status, UnsplashStatus.initial);
      expect(service.calls, 0);
    });

    test('emite estado de carga mientras busca fotografías', () async {
      final completer = Completer<List<UnsplashPhoto>>();

      service = FakeUnsplashService((query) => completer.future);
      cubit = createCubit(service);

      final search = cubit.searchPhotos('montañas');

      expect(cubit.state.status, UnsplashStatus.loading);

      completer.complete([createPhoto()]);
      await search;

      expect(cubit.state.status, UnsplashStatus.success);
    });

    test('emite éxito cuando encuentra fotografías', () async {
      service = FakeUnsplashService((query) async => [createPhoto()]);
      cubit = createCubit(service);

      await cubit.searchPhotos('montañas');

      expect(cubit.state.status, UnsplashStatus.success);
      expect(cubit.state.photos.length, 1);
      expect(cubit.state.photos.first.id, 'photo-1');
    });

    test('emite estado vacío cuando no encuentra fotografías', () async {
      await cubit.searchPhotos('lugares inexistentes');

      expect(cubit.state.status, UnsplashStatus.empty);
      expect(cubit.state.photos, isEmpty);
    });

    test('emite error cuando falla la búsqueda', () async {
      service = FakeUnsplashService(
        (query) async => throw Exception('Error de conexión'),
      );
      cubit = createCubit(service);

      await cubit.searchPhotos('montañas');

      expect(cubit.state.status, UnsplashStatus.failure);
      expect(cubit.state.errorMessage, contains('Error de conexión'));
    });
  });
}
