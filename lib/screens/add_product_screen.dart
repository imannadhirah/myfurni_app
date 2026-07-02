import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:supabase_flutter/supabase_flutter.dart';

class AddProductScreen extends StatefulWidget {

  final String sellerId;

  const AddProductScreen({
    super.key,
    required this.sellerId,
  });

  @override
  State<AddProductScreen> createState() =>
      _AddProductScreenState();
}

class _AddProductScreenState
    extends State<AddProductScreen> {

  File? selectedImage;

  String imageUrl = "";

  final picker = ImagePicker();

  final titleController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  final priceController =
      TextEditingController();

  final brandController =
      TextEditingController();

  final materialController =
      TextEditingController();

  final colorController =
      TextEditingController();

  final categoryController =
      TextEditingController();

  final weightController =
      TextEditingController();

  final maxWeightController =
      TextEditingController();

  final widthController =
      TextEditingController();

  final heightController =
      TextEditingController();

  final depthController =
      TextEditingController();

  bool isLoading = false;

  String? _failureReason;

  // NEW: progress tracking state
  bool isGenerating3D = false;
  int generationProgress = 0;
  String generationStatus = "";

  /// PICK IMAGE
  Future<void> pickImage() async {

    final pickedFile =
        await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {

      setState(() {

        selectedImage =
            File(pickedFile.path);
      });
    }
  }

  /// UPLOAD IMAGE TO SUPABASE
  Future<String> uploadImage() async {

    if (selectedImage == null) {
      return "";
    }

    final fileName =

        "${DateTime.now().millisecondsSinceEpoch}_${p.basename(selectedImage!.path)}";

    await Supabase.instance.client.storage

        .from('product-images')

        .upload(
          fileName,
          selectedImage!,
        );

    final imageUrl = Supabase
        .instance
        .client
        .storage

        .from('product-images')

        .getPublicUrl(fileName);

    return imageUrl;
  }

  /// SAVE PRODUCT
  void saveProduct() async {

    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        priceController.text.isEmpty || brandController.text.isEmpty || materialController.text.isEmpty || colorController.text.isEmpty || categoryController.text.isEmpty || weightController.text.isEmpty || maxWeightController.text.isEmpty || widthController.text.isEmpty || heightController.text.isEmpty || depthController.text.isEmpty ||
        selectedImage == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
              Text("Please fill all fields"),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
      isGenerating3D = false;
      generationProgress = 0;
      generationStatus = "Uploading image...";
    });

    /// upload image first
    imageUrl = await uploadImage();

    setState(() {
      generationStatus = "Starting 3D generation...";
    });

    final task =
        await ApiService.generate3D(
            imageUrl);

    final taskId =
        task["result"];

    setState(() {
      isGenerating3D = true;
      generationStatus = "Queued for generation...";
    });

    final modelUrl = await _pollForModel(taskId);

  if (modelUrl == null) {

        if (!mounted) return;

        setState(() {
          isLoading = false;
          isGenerating3D = false;
        });

        _showFailureDialog();

        return;
      }

    setState(() {
      isGenerating3D = false;
      generationStatus = "Saving product...";
    });

    final response =
        await ApiService.addProduct(

      titleController.text,

      descriptionController.text,

      double.parse(
          priceController.text),

      brandController.text,

      materialController.text,

      colorController.text,

      categoryController.text,

      double.parse(
          weightController.text),

      double.parse(
          maxWeightController.text),

      double.parse(
          widthController.text),

      double.parse(
          heightController.text),

      double.parse(
          depthController.text),

      imageUrl,

      modelUrl,

      widget.sellerId,
    );

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    if (response["message"] ==
        "Product added") {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
              Text("Product added"),
        ),
      );

      Navigator.pop(context, true);

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            response["message"] ?? "Failed to add product",
          ),
        ),
      );
    }
  }

  /// NEW: Polls the backend every 5s for 3D generation status/progress
Future<String?> _pollForModel(String taskId) async {

    const maxAttempts = 120; // 120 * 5s = 10 min ceiling
    int attempts = 0;

    while (attempts < maxAttempts) {

      await Future.delayed(const Duration(seconds: 5));

      try {

        final result = await ApiService.checkModelStatus(taskId);

        final status = result["status"];
        final progressRaw = result["progress"] ?? 0;
        final progress = progressRaw is int
            ? progressRaw
            : (progressRaw as num).toInt();

        if (!mounted) return null;

        setState(() {
          generationProgress = progress;
          generationStatus = _statusMessage(status, progress);
        });

        if (status == "SUCCEEDED") {
          return result["model_url"];
        }

        if (status == "FAILED" || status == "ERROR") {
          _failureReason = result["message"] ??
              "The 3D model could not be generated. Please try a different image and try again.";
          return null;
        }

      } catch (e) {
        // transient network hiccup, just try again next tick
      }

      attempts++;
    }

    // timed out
    _failureReason =
        "Generation is taking longer than expected. Please try again later.";
    return null;
  }

  void _showFailureDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: const [
            Icon(Icons.error_outline, color: Colors.redAccent),
            SizedBox(width: 8),
            Text("Generation Failed"),
          ],
        ),
        content: Text(
          _failureReason ??
              "Something went wrong while generating the 3D model. Please try again.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }


  /// NEW: Human-readable status message
  String _statusMessage(String? status, int progress) {
    switch (status) {
      case "PENDING":
        return "Queued for generation...";
      case "IN_PROGRESS":
        return "Generating 3D model... $progress%";
      case "SUCCEEDED":
        return "3D model ready!";
      case "FAILED":
        return "Generation failed";
      default:
        return "Processing...";
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey[100],

      appBar: AppBar(

        title:
            const Text("Add Product", style: TextStyle(color: Colors.white)),

        backgroundColor:
            Colors.indigo,
      ),

      body: Stack(
        children: [

          SingleChildScrollView(

            padding:
                const EdgeInsets.all(20),

            child: Container(

              padding:
                  const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.grey[200],

                borderRadius:
                    BorderRadius.circular(30),
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  _label("Product Name"),
                  _field(titleController),

                  const SizedBox(height: 15),

                  _label("Description"),

                  _field(
                    descriptionController,
                    maxLines: 3,
                  ),

                  const SizedBox(height: 15),

                  _label("Price"),
                  _field(priceController),

                  const SizedBox(height: 15),

                  _label("Brand"),
                  _field(brandController),

                  const SizedBox(height: 15),

                  _label("Material"),
                  _field(materialController),

                  const SizedBox(height: 15),

                  _label("Weight"),
                  _field(weightController),

                  const SizedBox(height: 15),

                  _label("Max Weight"),
                  _field(maxWeightController),

                  const SizedBox(height: 15),

                  _label("Width"),
                  _field(widthController),

                  const SizedBox(height: 15),

                  _label("Height"),
                  _field(heightController),

                  const SizedBox(height: 15),

                  _label("Depth"),
                  _field(depthController),

                  const SizedBox(height: 15),

                  _label("Color"),
                  _field(colorController),

                  const SizedBox(height: 15),

                  _label("Category"),
                  _field(categoryController),

                  const SizedBox(height: 20),

                      /// IMAGE UPLOAD
                  const Text(

                    "Upload Product Image",

                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // NEW: tips box
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.indigo.shade100),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline, size: 18, color: Colors.indigo.shade700),
                            const SizedBox(width: 6),
                            Text(
                              "Tips for best 3D results",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo.shade700,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _tipItem("Use a clear photo"),
                        _tipItem("Include only one product in the frame"),
                        _tipItem("Use a plain, uncluttered background"),
                        _tipItem("Capture the full product - avoid cropping"),
                        _tipItem("Avoid blurry, dark, or heavily angled shots"),
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: pickImage,

                    child: Container(

                      height: 180,
                      width: double.infinity,

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(20),

                        border: Border.all(
                          color:
                              Colors.grey.shade300,
                        ),
                      ),

                      child: selectedImage == null

                          ? const Column(

                              mainAxisAlignment:
                                  MainAxisAlignment.center,

                              children: [

                                Icon(
                                  Icons.cloud_upload,
                                  size: 50,
                                  color: Colors.grey,
                                ),

                                SizedBox(height: 10),

                                Text(
                                  "Tap to upload image",
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            )

                          : ClipRRect(

                              borderRadius:
                                  BorderRadius.circular(20),

                              child: Image.file(

                                selectedImage!,

                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(

                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(

                      onPressed:
                          isLoading
                              ? null
                              : saveProduct,

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.indigo,
                      ),

                      child: isLoading

                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )

                          : const Text(

                              "Save Product",

                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                    ),
                  )
                ],
              ),
            ),
          ),

          if (isLoading) _buildProgressOverlay(),
        ],
      ),
    );
  }

  /// NEW: Full-screen progress overlay shown during upload/generation/save
  Widget _buildProgressOverlay() {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 40),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isGenerating3D) ...[
                Text(
                  "$generationProgress%",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: generationProgress / 100,
                    backgroundColor: Colors.grey[300],
                    color: Colors.indigo,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 16),
              ] else
                const CircularProgressIndicator(color: Colors.indigo),
              const SizedBox(height: 10),
              Text(
                generationStatus,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14),
              ),
              if (isGenerating3D) ...[
                const SizedBox(height: 8),
                const Text(
                  "This can take 2-7 minutes. Please keep the app open.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    {int maxLines = 1}
  ) {

    return TextField(

      controller: controller,

      maxLines: maxLines,

      decoration: InputDecoration(

        filled: true,
        fillColor: Colors.white,

        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
        ),
      ),
    );
  }

  Widget _label(String text) {

    return Padding(

      padding:
          const EdgeInsets.only(
              bottom: 6),

      child: Text(

        text,

        style: const TextStyle(
          color: Colors.indigo,
        ),
      ),
    );
  }
}

Widget _tipItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "• ",
            style: TextStyle(
              color: Colors.indigo.shade700,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 12, color: Colors.grey[800]),
            ),
          ),
        ],
      ),
    );
  }