
import 'package:flutter/material.dart';
import 'package:myfurni_app/screens/productDetails_screen_seller.dart';
import '../models/furniture.dart';
import '../screens/productDetails_screen.dart';
import '../screens/edit_product_screen.dart';

class FurnitureCardSeller extends StatelessWidget {
  final Furniture item;

  const FurnitureCardSeller({super.key, required this.item, required Null Function() onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreenSeller(item: item),
          ),
        );
        // Handle card tap if needed
      },
      child: Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), // VERY light
      blurRadius: 10,
      offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
    
          Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              color: const Color(0xffE7E9F0),
              borderRadius: BorderRadius.circular(25),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Image.network(
                item.image,
                fit: BoxFit.cover,
              ),
            ),
          ),
    
          const SizedBox(width: 16),
    
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
    
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
    
                SizedBox(height: 6),
    
                Text(
                  item.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
    
                SizedBox(height: 14),
    
                Text(
                  "RM ${item.price.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    ),  
    );
  }
}