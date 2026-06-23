import 'package:flutter/material.dart';
import '../models/furniture.dart';
import 'viewer_3d_screen.dart';
import 'edit_product_screen.dart';
import '../services/api_service.dart';

class ProductDetailsScreenSeller
    extends StatefulWidget {

  final Furniture item;

  const ProductDetailsScreenSeller({
    super.key,
    required this.item,
  });

  @override
  State<ProductDetailsScreenSeller>
      createState() =>
          _ProductDetailsScreenSellerState();
}

class _ProductDetailsScreenSellerState
    extends State<ProductDetailsScreenSeller> {

  late Furniture item;

  @override
  void initState() {
    super.initState();

    item = widget.item;
  }

  Future<void> refreshProduct() async {

    final refreshedProduct =
        await ApiService.getProductById(
            item.id);

    setState(() {
      item = refreshedProduct;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[200],

      bottomNavigationBar:
          _bottomBar(item),

      body: Stack(
        children: [

          /// TOP IMAGE
          Container(
            height: 420,
            alignment: Alignment.center,

            child: item.image.isNotEmpty

               ? Image.network(
                    item.image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                  ) 

                : const Icon(
                    Icons.image,
                    size: 120,
                  ),
          ),

          /// BACK BUTTON
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.all(16),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  CircleAvatar(
                    backgroundColor:
                        Colors.indigo,

                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),

                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                //edit product button
                  ElevatedButton.icon(

                    onPressed: () async {

                          final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditProductScreen(
                              item: item,
                            ),
                          ),
                        );

                        if (result == true) {

                          refreshProduct(); // reload seller products

                        }

                      if (result == true) {
                        refreshProduct();
                      }
                    },

                    icon:
                        const Icon(Icons.edit),

                    label:
                        const Text(
                      "Edit Product",
                    ),

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.indigo,

                      foregroundColor:
                          Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// INFO PANEL
          DraggableScrollableSheet(

            initialChildSize: 0.50,
            minChildSize: 0.50,
            maxChildSize: 0.65,

            builder:
                (context, scrollController) {

              return Container(

                padding:
                    const EdgeInsets.fromLTRB(
                        30, 20, 20, 0),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      const BorderRadius.only(
                    topLeft:
                        Radius.circular(18),
                    topRight:
                        Radius.circular(18),
                  ),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.black
                          .withOpacity(0.13),

                      offset:
                          const Offset(0, 20),

                      blurRadius: 60,
                    ),
                  ],
                ),

                child: SingleChildScrollView(

                  controller: scrollController,

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      /// TITLE
                      Text(
                        item.title,

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight:
                              FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "by ${item.brand}",

                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12
                        ),
                      ),

                      Text(
                        "ID: ${item.id}",

                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// DESCRIPTION
                      Text(
                        item.description,

                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// DETAILS
                      const Text(
                        "Details",

                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),

                      const SizedBox(height: 10),

                      _detailRow(
                          "Brand",
                          item.brand),

                      _detailRow(
                          "Material",
                          item.material),

                      _detailRow(
                          "Color",
                          item.color),

                      _detailRow(
                          "Category",
                          item.category),

                      _detailRow(
                        "Weight",
                        "${item.weight} kg",    
                      ),

                      _detailRow(
                        "Max Weight",
                        "${item.maxWeight} kg"
                      ),

                      _detailRow(
                        "Dimensions",
                        "${item.width} x ${item.height} x ${item.depth} cm"
                      ),


                      const SizedBox(height: 40),

                      /// ACTION BUTTONS
                      Row(
                        children: [

                          const SizedBox(width: 12),

                          Expanded(
                            child: _actionButton("View 3D",(){

                              if (item.model3D == null ||
                                  item.model3D!.isEmpty) {

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(

                                  const SnackBar(
                                    content: Text(
                                      "3D model not available",
                                    ),
                                  ),
                                );

                                return;
                              }

                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder: (_) =>

                                      Viewer3DScreen(
                                        modelUrl:
                                            item.model3D!,
                                            width: item.width,
                                            height: item.height,
                                            depth: item.depth,
                                      ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

  Widget _actionButton(
      String text,
      VoidCallback onTap) {

    return ElevatedButton(

      onPressed: onTap,

      style: ElevatedButton.styleFrom(

        backgroundColor:
            Colors.indigo,

        foregroundColor:
            Colors.white,

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(16),
        ),
      ),

      child: Text(text),
    );
  }

 Widget _detailRow(
  String title,
  String value,
) {

  return Padding(

    padding: const EdgeInsets.symmetric(
      vertical: 4,
    ),

    child: Row(

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        SizedBox(

          width: 90,

          child: Text(

            title,

            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ),

        Expanded(

          child: Text(

            value,

            style: const TextStyle(
              color: Color.fromARGB(255, 65, 64, 64),
              fontSize: 12,
            ),

            textAlign: TextAlign.right,

            softWrap: true,

            overflow:
                TextOverflow.visible,
          ),
        ),
      ],
    ),
  );
}

Widget _bottomBar(Furniture item) {

  return Container(

    padding:
        const EdgeInsets.fromLTRB(
            20, 15, 20, 15),

    decoration: const BoxDecoration(
      color: Colors.indigo,
    ),

    child: SafeArea(

      child: Row(

        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Expanded(
            child: Text(

              "RM ${item.price.toStringAsFixed(2)}",

              overflow:
                  TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(width: 10),

          ElevatedButton.icon(

            onPressed: () {},

            icon:
                const Icon(Icons.shopping_cart),

            label:
                const Text("Add to cart"),

            style:
                ElevatedButton.styleFrom(

              backgroundColor:
                  Colors.orange,

              foregroundColor:
                  Colors.white,

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),

              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}