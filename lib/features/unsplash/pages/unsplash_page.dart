import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/unsplash_cubit.dart';
import '../bloc/unsplash_state.dart';
import '../models/unsplash_photo.dart';

class UnsplashPage extends StatelessWidget {
  const UnsplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UnsplashCubit(),
      child: const _UnsplashView(),
    );
  }
}

class _UnsplashView extends StatefulWidget {
  const _UnsplashView();

  @override
  State<_UnsplashView> createState() => _UnsplashViewState();
}

class _UnsplashViewState extends State<_UnsplashView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search() {
    context.read<UnsplashCubit>().searchPhotos(_searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explorar fotografías',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Encuentra inspiración en miles de fotografías.'),
            const SizedBox(height: 20),
            TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Buscar fotografías...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: _search,
                  icon: const Icon(Icons.arrow_forward),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<UnsplashCubit, UnsplashState>(
                builder: (context, state) {
                  switch (state.status) {
                    case UnsplashStatus.initial:
                      return const Center(
                        child: Text('Escribe algo para comenzar a explorar.'),
                      );

                    case UnsplashStatus.loading:
                      return const Center(child: CircularProgressIndicator());

                    case UnsplashStatus.empty:
                      return const Center(
                        child: Text('No encontramos fotografías.'),
                      );

                    case UnsplashStatus.failure:
                      return Center(child: Text(state.errorMessage));

                    case UnsplashStatus.success:
                      return GridView.builder(
                        itemCount: state.photos.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.8,
                            ),
                        itemBuilder: (context, index) {
                          final photo = state.photos[index];
                          return _PhotoCard(photo: photo);
                        },
                      );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoCard extends StatelessWidget {
  final UnsplashPhoto photo;

  const _PhotoCard({required this.photo});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PhotoDetailPage(photo: photo)),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: CachedNetworkImage(
          imageUrl: photo.smallUrl,
          fit: BoxFit.cover,
          placeholder: (_, _) =>
              const Center(child: CircularProgressIndicator()),
          errorWidget: (_, _, _) => const Icon(Icons.broken_image),
        ),
      ),
    );
  }
}

class PhotoDetailPage extends StatelessWidget {
  final UnsplashPhoto photo;

  const PhotoDetailPage({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fotografía')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: photo.regularUrl,
              width: double.infinity,
              fit: BoxFit.contain,
              placeholder: (_, _) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (_, _, _) => const Icon(Icons.broken_image),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    photo.description,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Fotografía de ${photo.photographerName}'),
                  const SizedBox(height: 8),
                  const Text('Fuente: Unsplash'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
