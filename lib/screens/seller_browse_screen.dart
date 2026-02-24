import 'package:flutter/material.dart';
import '../models/furniture.dart';
import '../widgets/furniture_card.dart';
import 'add_product_screen.dart';
import 'productDetails_screen.dart';

class SellerProductScreen extends StatelessWidget {
  const SellerProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 10),

              /// 🔥 TITLE + BUTTON
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    "My Product",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),

                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddProductScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text("Add Product"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔥 PRODUCT LIST
              Expanded(
                child: ListView.separated(
                  itemCount: furnitureList.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: 18),
                  itemBuilder: (context, index) {
                    final item = furnitureList[index];

                    return FurnitureCard(
                      item: item,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailsScreen(item: item),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


final List<Furniture> furnitureList = [
  Furniture(
    title: 'Iman Chair',
    image: 'assets/images/chair1.png',
    price: 'RM 110.10',
    idnumber : '3309909-10-92881',
    description: 'The world’s best chair ever',
    longDescription: 'This chair is designed with utmost comfort and style in mind. Crafted from high-quality materials, it offers exceptional durability and support. Whether you are working, relaxing, or entertaining guests, the Iman Chair provides the perfect seating solution. Its ergonomic design promotes good posture, while the sleek aesthetics make it a standout piece in any room. Upgrade your living space with the Iman Chair and experience unparalleled comfort and elegance.',
    brand: 'VASAGLE',
    dimensions: '30x30x40 cm',
    weight: '22',
    maxWeight: '150',
    material: 'Wood and Fabric',
    color: 'Grey',
    model3D: "assets/models/chair1.glb",
  ),
  Furniture(
    title: 'Modern Sofa',
    image: 'assets/images/chair2.png',
    price: 'RM 250.00',
    description: 'Comfortable and stylish sofa',
    idnumber : '3309909-10-92881',
    longDescription: 'This chair is designed with utmost comfort and style in mind. Crafted from high-quality materials, it offers exceptional durability and support. Whether you are working, relaxing, or entertaining guests, the Iman Chair provides the perfect seating solution. Its ergonomic design promotes good posture, while the sleek aesthetics make it a standout piece in any room. Upgrade your living space with the Iman Chair and experience unparalleled comfort and elegance.',
    brand: 'VASAGLE',
    dimensions: '30x30x40 cm',
    weight: '22',
    maxWeight: '150',
    material: 'Wood and Fabric',
    color: 'Grey',
    model3D: "assets/models/chair1.glb",
  ),
  Furniture(
    title: 'Wooden Table',
    image: 'assets/images/table1.png',
    price: 'RM 180.50',
    description: 'Elegant wooden dining table',
    longDescription: 'This chair is designed with utmost comfort and style in mind. Crafted from high-quality materials, it offers exceptional durability and support. Whether you are working, relaxing, or entertaining guests, the Iman Chair provides the perfect seating solution. Its ergonomic design promotes good posture, while the sleek aesthetics make it a standout piece in any room. Upgrade your living space with the Iman Chair and experience unparalleled comfort and elegance.',
    brand: 'VASAGLE',
    dimensions: '30x30x40 cm',
    weight: '22',
    maxWeight: '150',
    material: 'Wood and Fabric',
    color: 'Grey',
    idnumber : '3309909-10-92881',
    model3D: "assets/models/chair1.glb",
  ),
  Furniture(
    title: 'Wooden Lamp',
    image: 'assets/images/lamp1.png',
    price: 'RM 80.50',
    description: 'Elegant wooden dining lamp',
    longDescription: 'This chair is designed with utmost comfort and style in mind. Crafted from high-quality materials, it offers exceptional durability and support. Whether you are working, relaxing, or entertaining guests, the Iman Chair provides the perfect seating solution. Its ergonomic design promotes good posture, while the sleek aesthetics make it a standout piece in any room. Upgrade your living space with the Iman Chair and experience unparalleled comfort and elegance.',
    brand: 'VASAGLE',
    dimensions: '30x30x40 cm',
    weight: '22',
    maxWeight: '150',
    material: 'Wood and Fabric',
    color: 'Grey',
    idnumber : '3309909-10-92881',
    model3D: "assets/models/chair1.glb",
  ),Furniture(
    title: 'Europe Chair',
    image: 'assets/images/chair3.png',
    price: 'RM 180.50',
    description: 'Elegant wooden dining table',
    longDescription: 'This chair is designed with utmost comfort and style in mind. Crafted from high-quality materials, it offers exceptional durability and support. Whether you are working, relaxing, or entertaining guests, the Iman Chair provides the perfect seating solution. Its ergonomic design promotes good posture, while the sleek aesthetics make it a standout piece in any room. Upgrade your living space with the Iman Chair and experience unparalleled comfort and elegance.',
    brand: 'VASAGLE',
    dimensions: '30x30x40 cm',
    weight: '22',
    maxWeight: '150',
    material: 'Wood and Fabric',
    color: 'Grey',
    idnumber : '3309909-10-92881',
    model3D: "assets/models/chair1.glb",
  ),
];

class NoGlowScroll extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
