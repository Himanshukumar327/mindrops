import 'package:flutter/material.dart';

class GifFile extends StatelessWidget {
  final Map gif;

  const GifFile({super.key, required this.gif});

  @override
  Widget build(BuildContext context) {
    final mediaList = gif["media"];

    if (mediaList == null || mediaList.isEmpty) {
      return Center(child: Text("No media"));
    }

    final media = mediaList[0];

    String? url;

    if (media.containsKey("gif")) {
      url = media["gif"]["url"];
    } else if (media.containsKey("webp")) {
      url = media["webp"]["url"];
    } else if (media.containsKey("mp4")) {
      // NOTE: For video you should use VideoPlayer
      return Container(
        color: Colors.black,
        child: Center(child: Text("Video Not Supported Here")),
      );
    }

    if (url == null) {
      return Center(child: Text("URL not found"));
    }

    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Center(child: Text("Load failed")),
    );
  }
}
