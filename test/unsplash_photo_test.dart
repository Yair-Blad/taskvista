import 'package:flutter_test/flutter_test.dart';
import 'package:taskvista/features/unsplash/models/unsplash_photo.dart';

void main() {
  group('UnsplashPhoto', () {
    test('convierte correctamente un JSON a UnsplashPhoto', () {
      final json = {
        'id': 'photo-1',
        'description': 'Paisaje de montaña',
        'alt_description': 'Montañas al amanecer',
        'urls': {
          'small': 'https://example.com/small.jpg',
          'regular': 'https://example.com/regular.jpg',
        },
        'user': {
          'name': 'Fotógrafo',
          'links': {'html': 'https://example.com/photographer'},
        },
        'links': {'html': 'https://example.com/photo'},
      };

      final photo = UnsplashPhoto.fromJson(json);

      expect(photo.id, 'photo-1');
      expect(photo.description, 'Paisaje de montaña');
      expect(photo.smallUrl, 'https://example.com/small.jpg');
      expect(photo.regularUrl, 'https://example.com/regular.jpg');
      expect(photo.photographerName, 'Fotógrafo');
      expect(photo.photographerUrl, 'https://example.com/photographer');
      expect(photo.photoPageUrl, 'https://example.com/photo');
    });

    test('utiliza alt_description cuando description es nula', () {
      final json = {
        'id': 'photo-2',
        'description': null,
        'alt_description': 'Un bosque',
        'urls': {
          'small': 'https://example.com/small.jpg',
          'regular': 'https://example.com/regular.jpg',
        },
        'user': {
          'name': 'Fotógrafo',
          'links': {'html': 'https://example.com/photographer'},
        },
        'links': {'html': 'https://example.com/photo'},
      };

      final photo = UnsplashPhoto.fromJson(json);

      expect(photo.description, 'Un bosque');
    });

    test('utiliza descripción predeterminada cuando ambas son nulas', () {
      final json = {
        'id': 'photo-3',
        'description': null,
        'alt_description': null,
        'urls': {
          'small': 'https://example.com/small.jpg',
          'regular': 'https://example.com/regular.jpg',
        },
        'user': {
          'name': 'Fotógrafo',
          'links': {'html': 'https://example.com/photographer'},
        },
        'links': {'html': 'https://example.com/photo'},
      };

      final photo = UnsplashPhoto.fromJson(json);

      expect(photo.description, 'Fotografía sin descripción');
    });
  });
}
