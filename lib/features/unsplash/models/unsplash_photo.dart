class UnsplashPhoto {
  final String id;
  final String description;
  final String smallUrl;
  final String regularUrl;
  final String photographerName;
  final String photographerUrl;
  final String photoPageUrl;

  const UnsplashPhoto({
    required this.id,
    required this.description,
    required this.smallUrl,
    required this.regularUrl,
    required this.photographerName,
    required this.photographerUrl,
    required this.photoPageUrl,
  });

  factory UnsplashPhoto.fromJson(Map<String, dynamic> json) {
    final urls = json['urls'] as Map<String, dynamic>;
    final user = json['user'] as Map<String, dynamic>;
    final userLinks = user['links'] as Map<String, dynamic>;
    final links = json['links'] as Map<String, dynamic>;

    return UnsplashPhoto(
      id: json['id'] as String,
      description:
          (json['description'] ??
                  json['alt_description'] ??
                  'Fotografía sin descripción')
              as String,
      smallUrl: urls['small'] as String,
      regularUrl: urls['regular'] as String,
      photographerName: user['name'] as String,
      photographerUrl: userLinks['html'] as String,
      photoPageUrl: links['html'] as String,
    );
  }
}
