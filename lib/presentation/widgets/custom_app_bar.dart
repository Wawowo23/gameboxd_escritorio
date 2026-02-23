import 'dart:io';

import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.texto,
    required this.url,
    this.bannerPath,
  });

  final String? url;
  final String texto;
  final bannerPath;

  @override
  Widget build(BuildContext context) {
    Widget _getBackgroud() {
      if (bannerPath != null && File(bannerPath!).existsSync()) {
        return Image.file(File(bannerPath!), fit: BoxFit.cover);
      }
      return FadeInImage(
        placeholder: AssetImage('assets/images/loading.gif'),
        image: NetworkImage(
          (url == null || url!.isEmpty)
              ? 'https://placehold.co/600x400.png?text=$texto'
              : url!,
        ),
        fit: BoxFit.cover,
        imageErrorBuilder: (context, error, stackTrace) => Image(
          image: NetworkImage('https://placehold.co/600x400.png?text=$texto'),
        ),
      );
    }

    return SliverAppBar(
      backgroundColor: Colors.indigo,
      expandedHeight: 200,
      floating: false,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Container(
          alignment: Alignment.bottomCenter,
          color: Colors.black12,
          width: double.infinity,
        ),
        background: _getBackgroud(),
      ),
    );
  }
}
