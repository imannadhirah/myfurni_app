import 'package:flutter/material.dart';
import '../models/furniture.dart';
import '../widgets/furniture_card_seller.dart';
import 'add_product_screen.dart';
import 'productDetails_screen_seller.dart';
import '../services/api_service.dart';

class SellerProductScreen
    extends StatefulWidget {

  final String sellerId;

  const SellerProductScreen({
    super.key,
    required this.sellerId,
  });

  @override
  State<SellerProductScreen>
      createState() =>
          _SellerProductScreenState();
}

class _SellerProductScreenState
    extends State<SellerProductScreen> {

  List<Furniture> furnitureList = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    fetchSellerProducts();
  }

  void fetchSellerProducts() async {

    setState(() {
      isLoading = true;
    });

    try {

      final products =
          await ApiService.getSellerProducts(
              widget.sellerId);

      setState(() {

        furnitureList = products;

        isLoading = false;
      });

    } catch (e) {

      setState(() {
        isLoading = false;
      });

      print(e);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            "Failed to load products: $e",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey[100],

      body: SafeArea(

        child: Padding(

          padding:
              const EdgeInsets.symmetric(
                  horizontal: 24),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),

              

              /// TITLE + BUTTON
              Row(

                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  const Expanded(

                    child: Text(

                      "My Product",

                      overflow:
                          TextOverflow
                              .ellipsis,

                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight.bold,
                        color:
                            Colors.indigo,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  ElevatedButton.icon(

                    onPressed: () async {

                      final added =
                          await Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                              AddProductScreen(
                                sellerId:
                                    widget
                                        .sellerId,
                              ),
                        ),
                      );

                      if (added == true) {
                        fetchSellerProducts();
                      }
                    },

                    icon: const Icon(
                      Icons.add,
                      size: 18,
                    ),

                    label:
                        const Text(
                            "Add"),

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.indigo,

                      foregroundColor:
                          Colors.white,

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(16),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// PRODUCT LIST
              Expanded(

                child: isLoading

                    ? const Center(
                        child:
                            CircularProgressIndicator(),
                      )

                    : furnitureList.isEmpty

                        ? const Center(
                            child: Text(
                              "No products found.",
                            ),
                          )

                        : ListView.separated(

                            itemCount:
                                furnitureList.length,

                            separatorBuilder:
                                (_, __) =>
                                    const SizedBox(
                              height: 5,
                            ),

                            itemBuilder:
                                (context, index) {

                              final item =
                                  furnitureList[
                                      index];

                              return FurnitureCardSeller(

                                item: item,

                                onTap: () {

                                  Navigator.push(

                                    context,

                                    MaterialPageRoute(

                                      builder: (_) =>
                                          ProductDetailsScreenSeller(
                                            item:
                                                item,
                                          ),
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

class NoGlowScroll
    extends ScrollBehavior {

  @override
  Widget buildOverscrollIndicator(

    BuildContext context,
    Widget child,
    ScrollableDetails details,

  ) {

    return child;
  }
}