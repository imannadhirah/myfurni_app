import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Viewer3DScreen extends StatelessWidget {

  final String modelUrl;

  final double? width;
  final double? height;
  final double? depth;

  const Viewer3DScreen({

    super.key,

    required this.modelUrl,

    this.width,
    this.height,
    this.depth,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "3D Viewer",
        ),

        backgroundColor: Colors.indigo,

        foregroundColor: Colors.white,
      ),

      body: Column(

        children: [

          /// 3D MODEL
          Expanded(

              child: modelUrl.trim().isEmpty

                  ? Center(

                      child: Column(

                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        children: [

                          Icon(

                            Icons.view_in_ar_outlined,

                            size: 80,

                            color: Colors.grey.shade400,
                          ),

                          const SizedBox(height: 16),

                          const Text(

                            "3D View Not Available",

                            style: TextStyle(

                              fontSize: 20,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(

                            "This product does not have a 3D model.",

                            textAlign:
                                TextAlign.center,

                            style: TextStyle(

                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )

                  : ModelViewer(

                      src: modelUrl,

                      alt: "Furniture 3D Model",

                      autoRotate: true,

                      cameraControls: true,

                      ar: true,
                    ),
            ),

          /// DIMENSIONS SECTION
          Container(

            width: double.infinity,

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(

              color: Colors.indigo.shade50,

              border: Border(

                top: BorderSide(
                  color: Colors.grey.shade300,
                ),
              ),
            ),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Text(

                  "Actual Dimensions",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                _dimensionRow(
                  "Width",
                  width,
                ),

                _dimensionRow(
                  "Height",
                  height,
                ),

                _dimensionRow(
                  "Depth",
                  depth,
                ),

                const SizedBox(height: 12),

                Container(

                  padding:
                      const EdgeInsets.all(12),

                  decoration: BoxDecoration(

                    color:
                        Colors.orange.shade50,

                    borderRadius:
                        BorderRadius.circular(
                            10),
                  ),

                  child: const Text(

                    "Use these dimensions as a reference when viewing the model in AR.",
                    style: TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dimensionRow(
    String title,
    double? value,
  ) {

    return Padding(

      padding:
          const EdgeInsets.symmetric(
              vertical: 2),

      child: Row(

        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Text(

            title,

            style: const TextStyle(

              color: Colors.grey,

              fontWeight:
                  FontWeight.w500,
            ),
          ),

          Text(

            value == null
                ? "-"
                : "${value.toStringAsFixed(0)} cm",

            style: const TextStyle(

              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}