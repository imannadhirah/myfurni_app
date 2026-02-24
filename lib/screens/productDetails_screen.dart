import 'package:flutter/material.dart';
import '../models/furniture.dart';
import 'viewer_3d_screen.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Furniture item;

  const ProductDetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.grey[200],
     bottomNavigationBar: _bottomBar(),

      body: Stack(
        children: [

          /// ✅ TOP IMAGE
          Container(
            height: 420,
            alignment: Alignment.center,
            child: Image.asset(
              item.image,
              fit: BoxFit.contain,
            ),
          ),

          /// ✅ BACK BUTTON
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: CircleAvatar(
                backgroundColor: Colors.indigo,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ),

          /// ✅ SCROLLABLE INFO PANEL
          DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.55,
            maxChildSize: 0.65,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.fromLTRB(30, 20, 20, 0),

                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                  boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.13),
                    offset: const Offset(0, 20),
                    blurRadius: 60,
                  ),
                ],
                ),

                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// TITLE + BUTTONS
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(0,8.0,0,0),
                                  child: Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.indigo,
                                    ),
                                  ),
                                ),
                              Text("by ${item.brand}", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w400),),
                              Text("ID: ${item.idnumber}", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w400),),

                              ],
                              
                            ),
                           
                            
                          ),

                          Column(
                            children: [
                              _actionButton("View in AR", (){
                              }),
                              const SizedBox(height: 10),
                              _actionButton("View 3D",(){
                                Navigator.push(context, MaterialPageRoute(builder: (_) => const Viewer3DScreen()));
                              }),
                            ],
                          )
                        ],
                      ),

                      const SizedBox(height: 20),

                      Text(
                        item.longDescription,
                        style: const TextStyle(
                          color: Colors.grey,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// DETAILS
                      const Text(
                        "Details",
                        style: TextStyle(
                          fontSize:14,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),

                      const SizedBox(height: 10),

                      _detailRow("Brand", item.brand),
                      _detailRow("Dimensions", item.dimensions),
                      _detailRow("Weight(kg)", item.weight),
                      _detailRow("Max Weight(kg)", item.maxWeight),
                      _detailRow("Material", item.material),
                      _detailRow("Color", item.color),

                      const SizedBox(height: 30),

                      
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

  /// 🔥 Reusable Widgets (Senior habit)

  Widget _actionButton(String text, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(text),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text(value),
        ],
      ),
    );
  }
}

Widget _bottomBar() {
  return Container(
    padding: const EdgeInsets.fromLTRB(30, 20, 20, 20),

    decoration: const BoxDecoration(
      color: Colors.indigo,

    ),

    child: SafeArea( // ⭐ prevents phone gesture overlap
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          const Text(
            "RM 110.10",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart),
            label: const Text("Add to cart"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
