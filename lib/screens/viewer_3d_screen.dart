import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Viewer3DScreen extends StatelessWidget {
  const Viewer3DScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("3D Viewer"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: const ModelViewer(
        src: 'assets/models/chair1.glb',

        alt: "3D Chair",

        autoRotate: true,
        cameraControls: true,

        /// 🔥 Enables AR button automatically
        ar: true,

        /// iOS support
        //iosSrc: 'assets/models/chair.usdz',
      ),
    );
  }
}
