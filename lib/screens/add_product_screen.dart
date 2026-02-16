import 'package:flutter/material.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Column(
          children: [

            /// 🔥 TOP BAR
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              child: Row(
                children: [

                  /// BACK BUTTON
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.indigo,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back,
                          color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Add Product",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 40), // balance
                ],
              ),
            ),

            const Divider(height: 1),

            /// 🔥 FORM AREA
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      _label("Product Name"),
                      _inputField(),

                      const SizedBox(height: 16),

                      _label("Product Description"),
                      _inputField(maxLines: 3),

                      const SizedBox(height: 20),

                      const Text(
                        "Details",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// WIDTH HEIGHT DEPTH
                      Row(
                        children: [
                          Expanded(child: _smallInput("Width")),
                          const SizedBox(width: 10),
                          Expanded(child: _smallInput("Height")),
                          const SizedBox(width: 10),
                          Expanded(child: _smallInput("Depth")),
                        ],
                      ),

                      const SizedBox(height: 16),

                      /// WEIGHTS
                      Row(
                        children: [
                          Expanded(child: _smallInput("Weight")),
                          const SizedBox(width: 10),
                          Expanded(
                              child: _smallInput("Max Weight")),
                        ],
                      ),

                      const SizedBox(height: 16),

                      _label("Materials"),
                      _inputField(),

                      const SizedBox(height: 16),

                      _label("Color"),
                      _inputField(),

                      const SizedBox(height: 20),

                      const Text(
                        "Upload Picture (3D image will be generated)",
                        style: TextStyle(color: Colors.grey),
                      ),

                      const SizedBox(height: 8),

                      /// UPLOAD BOX
                      Container(
                        height: 130,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(18),
                          border: Border.all(
                              color: Colors.grey.shade400),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.cloud_upload_outlined,
                            size: 40,
                            color: Colors.grey,
                          ),
                        ),
                      ),

                      const SizedBox(height: 26),

                      /// SAVE BUTTON
                      Align(
                        alignment: Alignment.centerRight,
                        child: SizedBox(
                          width: 120,
                          height: 45,
                          child: ElevatedButton(
                            onPressed: () {},
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  Colors.indigo,
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        20),
                              ),
                            ),
                            child: const Text(
                              "Save",
                              style: TextStyle(
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _label(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: const TextStyle(color: Colors.grey),
    ),
  );
}


Widget _inputField({int maxLines = 1}) {
  return TextField(
    maxLines: maxLines,
    cursorColor: Colors.indigo,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.grey[100],

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Colors.indigo,
          width: 2,
        ),
      ),
    ),
  );
}

Widget _smallInput(String hint) {
  return TextField(
    cursorColor: Colors.indigo,
    decoration: InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey[100],

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide:
            BorderSide(color: Colors.grey.shade300),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Colors.indigo,
          width: 2,
        ),
      ),
    ),
  );
}
