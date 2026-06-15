import 'package:flutter/material.dart';
import '../models/furniture.dart';
import '../services/api_service.dart';

class EditProductScreen extends StatefulWidget {

  final Furniture item;

  const EditProductScreen({
    super.key,
    required this.item,
  });

  @override
  State<EditProductScreen> createState() =>
      _EditProductScreenState();
}

class _EditProductScreenState
    extends State<EditProductScreen> {

  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController brandController;
  late TextEditingController materialController;
  late TextEditingController colorController;
  late TextEditingController priceController;
  late TextEditingController categoryController;
  late TextEditingController weightController;
  late TextEditingController maxWeightController;
  late TextEditingController heightController;
  late TextEditingController widthController;
  late TextEditingController depthController;

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(
            text: widget.item.title);

    descriptionController =
        TextEditingController(
            text: widget.item.description);

    brandController =
        TextEditingController(
            text: widget.item.brand);

    materialController =
        TextEditingController(
            text: widget.item.material);

    colorController =
        TextEditingController(
            text: widget.item.color);

    priceController =
        TextEditingController(
            text: widget.item.price.toString());

    categoryController =
        TextEditingController(
            text: widget.item.category);

    weightController =
        TextEditingController(
            text: widget.item.weight.toString());

    maxWeightController =
        TextEditingController(
            text: widget.item.maxWeight.toString());

    heightController =
        TextEditingController(
            text: widget.item.height.toString());

    widthController =
        TextEditingController(
            text: widget.item.width.toString());

    depthController =
        TextEditingController(
            text: widget.item.depth.toString());
  }

  void updateProduct() async {

    print("Updating product with ID: ${widget.item.id}");

    final response =
        await ApiService.updateProduct(

          widget.item.id,
          titleController.text,
          descriptionController.text,
          brandController.text,
          materialController.text,
          colorController.text,
          double.parse(priceController.text),
          categoryController.text,
          double.parse(weightController.text),
          double.parse(maxWeightController.text),
          double.parse(heightController.text),
          double.parse(widthController.text),
          double.parse(depthController.text)
        );

    print(response);

    if (response["message"] ==
        "Product updated") {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
              Text("Product updated"),
        ),
      );

      Navigator.pop(context, true);

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
              Text("Update failed"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text("Edit Product"),
        backgroundColor:
            Colors.indigo,
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(20),

        child: SingleChildScrollView(

          child: Column(
            children: [

              _field(
                "Product Name",
                titleController,
              ),

              const SizedBox(height: 16),

              _field(
                "Description",
                descriptionController,
                maxLines: 3,
              ),

              const SizedBox(height: 16),

              _field(
                "Brand",
                brandController,
              ),

              const SizedBox(height: 16),

              _field(
                "Material",
                materialController,
              ),

              const SizedBox(height: 16),

              _field(
                "Color",
                colorController,
              ),

              const SizedBox(height: 16),

              _field(
                "Price", priceController
              ),

              const SizedBox(height: 16),

              _field(
                "Category",
                categoryController,
              ),

              const SizedBox(height: 16),

              _field(
                "Weight",
                weightController,
              ),

              const SizedBox(height: 16),

              _field(
                "Max Weight",
                maxWeightController,
              ),

              const SizedBox(height: 16),

              _field(
                "Height",
                heightController,
              ),

              const SizedBox(height: 16),

              _field(
                "Width",
                widthController,
              ),

              const SizedBox(height: 16),

              _field(
                "Depth",
                depthController,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  onPressed:
                      updateProduct,

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.indigo,
                  ),

                  child: const Text(
                    "Save Changes",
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
    String hint,
    TextEditingController controller,
    {int maxLines = 1}
  ) {

    return TextField(
      controller: controller,
      maxLines: maxLines,

      decoration: InputDecoration(
        hintText: hint,

        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
        ),
      ),
    );
  }
}