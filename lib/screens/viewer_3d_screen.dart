import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Viewer3DScreen extends StatelessWidget {

  final String modelUrl;

  const Viewer3DScreen({

    super.key,

    required this.modelUrl,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "3D Viewer",
        ),

        backgroundColor:
            Colors.indigo,

        foregroundColor:
            Colors.white,
      ),

      body: ModelViewer(

        src: modelUrl,

        alt: "Furniture 3D Model",

        autoRotate: true,

        cameraControls: true,

        ar: true,
      ),
    );
  }
}