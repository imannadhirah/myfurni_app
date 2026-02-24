import 'package:flutter/material.dart';
import 'package:myfurni_app/screens/profile_screen.dart';
import 'register_screen.dart';
import 'login_screen.dart'; 
import '../models/furniture.dart';
import 'productDetails_screen.dart';
import '../widgets/furniture_card.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';


class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              /// TITLE
              const Text(
                "MyFurni AR",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 10),

              /// SEARCH BAR
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// CATEGORY LIST
              SizedBox(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryChip("All", true),
                    CategoryChip("Chair", false),
                    CategoryChip("Table", false),
                    CategoryChip("Lamp", false),
                    CategoryChip("Bed", false),
                    CategoryChip("Sofa", false),
                  ],
                ),
              ),

              const SizedBox(height: 11),

              /// PRODUCT LIST
              Expanded(
                child: ListView.builder(
                  itemCount: furnitureList.length,
                  itemBuilder: (context, index) {
                    final item = furnitureList[index];

                    return FurnitureCard(
                      item: item,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailsScreen(item: item),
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

class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;

  const CategoryChip(this.label, this.selected, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.indigo : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.grey,
            fontWeight: FontWeight.w600,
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
    model3D: "assets/models/chair1.glb"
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