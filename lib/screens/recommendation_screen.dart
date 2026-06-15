import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/furniture.dart';
import 'productDetails_screen.dart';

class RecommendationScreen extends StatefulWidget {

  final String productId;
  final String userId;

  const RecommendationScreen({
    super.key,
    required this.productId,
    required this.userId,
  });

  @override
  State<RecommendationScreen>
      createState() =>
      _RecommendationScreenState();
}

class _RecommendationScreenState
    extends State<RecommendationScreen> {

  List products = [];

  bool loading = true;

  @override
  void initState() {

    super.initState();

    loadRecommendations();
  }

  Future<void>
      loadRecommendations() async {

    final data =
        await ApiService
            .getRecommendations(
      widget.productId,
    );

    setState(() {

      products = data;

      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "AI Recommendations",
        ),
      ),

      body: loading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : ListView.builder(

              itemCount:
                  products.length,

              itemBuilder:
                  (context, index) {

                final p =
                Furniture.fromJson(
                  products[index],
                );

                return FurnitureCard(
                  item: p,

                  onTap:(){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailsScreen(
                              item: p,
                              userId: widget.userId, // Pass userId if needed
                            ),
                      ),
                    );
                  }
                );
              },
            ),
    );
  }
}


class FurnitureCard
    extends StatelessWidget {

  final Furniture item;

  final VoidCallback onTap;

  const FurnitureCard({

    super.key,

    required this.item,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      borderRadius:
          BorderRadius.circular(30),

      onTap: onTap,

      child: Container(

        margin:
            const EdgeInsets.symmetric(
                vertical: 10),

        padding:
            const EdgeInsets.all(12),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
              BorderRadius.circular(30),

          boxShadow: [

            BoxShadow(

              color: Colors.black
                  .withOpacity(0.05),

              blurRadius: 10,

              offset:
                  const Offset(0, 5),
            ),
          ],
        ),

        child: Row(

          children: [

            /// IMAGE
            Container(

              width: 130,
              height: 130,

              decoration: BoxDecoration(

                color:
                    const Color(0xffE7E9F0),

                borderRadius:
                    BorderRadius.circular(
                        25),
              ),

              child: ClipRRect(

                borderRadius:
                    BorderRadius.circular(
                        25),

                child: item.image
                        .startsWith("http")

                    ? Image.network(

                        item.image,

                        fit: BoxFit.cover,
                      )

                    : const Icon(
                        Icons.image,
                        size: 60,
                      ),
              ),
            ),

            const SizedBox(width: 16),

            /// DETAILS
            Expanded(

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(

                    item.title,

                    style:
                        const TextStyle(

                      fontSize: 16,

                      fontWeight:
                          FontWeight.bold,

                      color:
                          Colors.indigo,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(

                    item.description,

                    maxLines: 2,

                    overflow:
                        TextOverflow.ellipsis,

                    style:
                        const TextStyle(

                      fontSize: 12,

                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(

                    "RM ${item.price.toStringAsFixed(2)}",

                    style:
                        const TextStyle(

                      fontSize: 16,

                      fontWeight:
                          FontWeight.bold,

                      color:
                          Colors.indigo,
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