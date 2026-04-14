import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/gallery_viewmodel.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<GalleryViewmodel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Argus - Galleria'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Provider.of<GalleryViewmodel>(
              context,
              listen: false,
            ).deleteImage,
          ),
        ],
      ),
      body: Column(
        children: [
          if (vm.isUploading) const LinearProgressIndicator(),
          Expanded(
            child: StreamBuilder(
              stream: vm.imageStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting)
                  return const Center(child: CircularProgressIndicator());

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text('No hay imágenes en la galería'),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final img = snapshot.data![index];
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: img.url,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              Container(color: Colors.grey[200]),
                        ),
                        Positioned(
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => vm.deleteImage(img),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: vm.isUploading ? null : () => vm.upLoadNewImage(),
        child: const Icon(Icons.add_a_photo),
      ),
    );
  }
}
