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
  });

  /// upload image first
  imageUrl = await uploadImage();

  final task =
    await ApiService.generate3D(
        imageUrl);

  final taskId =
      task["result"];

  final modelUrl =
      await ApiService.waitForModel(
          taskId);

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

      const SnackBar(
        content:
            Text("Failed to add product"),
      ),
    );
    if (response.containsKey("message")) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            response["message"],
          ),
        ),
      );

  return;
}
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

      body: SingleChildScrollView(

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