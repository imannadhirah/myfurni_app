import 'package:flutter/material.dart';

import '../services/api_service.dart';

class CartPageScreen extends StatefulWidget {

  final String userId;

  const CartPageScreen({

    super.key,

    required this.userId,
  });

  @override
  State<CartPageScreen> createState() =>
      _CartPageScreenState();
}

class _CartPageScreenState
    extends State<CartPageScreen> {

  List cartItems = [];

  bool isLoading = true;

  double totalPrice = 0;

  @override
  void initState() {

    super.initState();

    fetchCart();
  }

  Future<void> fetchCart() async {

    try {

      final data =
          await ApiService.getCart(
        widget.userId,
      );

      double total = 0;

      for (var item in data) {

        final product =
            item["Products"];

        total +=
            (product["price"] ?? 0) *
                (item["quantity"] ?? 1);
      }

      setState(() {

        cartItems = data;

        totalPrice = total;

        isLoading = false;
      });

    } catch (e) {

      print(e);

      setState(() {
        isLoading = false;
      });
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

              /// TITLE
              const Text(

                "My Cart",

                style: TextStyle(

                  fontSize: 32,

                  fontWeight:
                      FontWeight.bold,

                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 20),

              /// CART LIST
              Expanded(

                child: isLoading

                    ? const Center(
                        child:
                            CircularProgressIndicator(),
                      )

                    : cartItems.isEmpty

                        ? const Center(
                            child: Text(
                                "Cart is empty"),
                          )

                        : ListView.separated(

                            itemCount:
                                cartItems.length,

                            separatorBuilder:
                                (_, __) =>
                                    const SizedBox(
                                        height: 18),

                            itemBuilder:
                                (context, index) {

                              final cart =
                                  cartItems[index];

                              final product =
                                  cart["Products"];

                              return CartItemCard(

                              product:product,

                              quantity:
                              cart["quantity"],


                              onDelete:() async {

                                await ApiService.deleteCartItem(

                                widget.userId,
                                product["id"].toString(),

                                );

                                await fetchCart();

                                setState((){});

                                },

                                onAdd:() async {

                                await ApiService.updateQuantity(

                                widget.userId,
                                product["id"].toString(),
                                "add"

                                );

                                await fetchCart();

                                setState((){});

                                },

                                onMinus:() async {

                                await ApiService.updateQuantity(

                                widget.userId,
                                product["id"].toString(),
                                "minus"

                                );

                                await fetchCart();

                                setState((){});

                                },
                              );
                            },
                          ),
              ),

              /// TOTAL + CHECKOUT
              Container(

                padding:
                    const EdgeInsets.all(20),

                margin:
                    const EdgeInsets.only(
                        bottom: 20),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                          30),
                ),

                child: Column(

                  children: [

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [

                        const Text(

                          "Total price:",

                          style: TextStyle(

                            fontSize: 16,

                            color:
                                Colors.indigo,
                          ),
                        ),

                        Text(

                          "RM ${totalPrice.toStringAsFixed(2)}",

                          style:
                              const TextStyle(

                            fontSize: 18,

                            fontWeight:
                                FontWeight.bold,

                            color:
                                Colors.indigo,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    /// CHECKOUT BUTTON
                    SizedBox(

                      width: double.infinity,

                      height: 55,

                      child: ElevatedButton(

                        onPressed:() async {

                          await ApiService.checkout(
                          widget.userId
                          );

                          await fetchCart();

                          ScaffoldMessenger.of(context)
                          .showSnackBar(

                          const SnackBar(

                          content:
                          Text(
                          "Checkout successful"
                          ),
                          ),
                          );

                          },

                        style:
                            ElevatedButton.styleFrom(

                          backgroundColor:
                              Colors.indigo,

                          shape:
                              RoundedRectangleBorder(

                            borderRadius:
                                BorderRadius.circular(
                                    14),
                          ),
                        ),

                        child: const Text(

                          "Checkout",

                          style: TextStyle(

                            fontSize: 18,

                            fontWeight:
                                FontWeight.bold,

                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CartItemCard extends StatelessWidget {

  final dynamic product;
  final int quantity;
  final VoidCallback onDelete;
  final VoidCallback onAdd;
  final VoidCallback onMinus;

  const CartItemCard({

    super.key,

    required this.product,
    required this.quantity,
    required this.onDelete,
    required this.onAdd,
    required this.onMinus,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
          const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(24),

        boxShadow: [

          BoxShadow(

            color:
                Colors.black.withOpacity(
                    0.04),

            blurRadius: 10,

            offset:
                const Offset(0, 6),
          )
        ],
      ),

      child: Row(

        children: [

          /// IMAGE
          Container(

            width: 90,
            height: 90,

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:
                  BorderRadius.circular(
                      18),
            ),

            child: ClipRRect(

              borderRadius:
                  BorderRadius.circular(
                      18),

              child:
                  product["image"] != null &&
                          product["image"]
                              .toString()
                              .startsWith(
                                  "http")

                      ? Image.network(

                          product["image"],

                          fit: BoxFit.cover,
                        )

                      : const Icon(
                          Icons.image,
                          size: 50,
                        ),
            ),
          ),

          const SizedBox(width: 14),

          /// DETAILS
          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Row(

                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,

                  children: [

                    Expanded(

                      child: Text(

                        product["title"] ??
                            "No title",

                        overflow:
                            TextOverflow
                                .ellipsis,

                        maxLines: 1,

                        style:
                            const TextStyle(

                          fontWeight:
                              FontWeight.bold,

                          fontSize: 16,

                          color:
                              Colors.indigo,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    GestureDetector(

                    onTap:onDelete,

                    child:const Icon(
                    Icons.close,
                    size: 18,
                    color:Colors.grey,
                    ),
                    )

                  ],
                ),

                const SizedBox(height: 4),

                Text(

                  "Color: ${product["color"] ?? "N/A"}",

                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 8),

                Row(

                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,

                  children: [

                    Text(

                      "RM ${(product["price"] ?? 0).toString()}",

                      style:
                          const TextStyle(

                        fontWeight:
                            FontWeight.bold,

                        color:
                            Colors.indigo,
                      ),
                    ),

                    /// QUANTITY BOX
                    Container(

                      padding:
                          const EdgeInsets.symmetric(
                              horizontal: 6),

                      decoration:
                          BoxDecoration(

                        borderRadius:
                            BorderRadius.circular(
                                10),

                        border: Border.all(
                          color: Colors
                              .grey.shade300,
                        ),
                      ),

                      child: Row(

                        children: [

                          GestureDetector(

                          onTap:onMinus,

                          child:const Icon(
                          Icons.remove,
                          size:18,
                          ),
                          ),


                          const SizedBox(
                              width: 6),

                          Text(
                              quantity.toString()),

                          const SizedBox(
                              width: 6),

                          GestureDetector(

                          onTap:onAdd,

                          child:const Icon(
                          Icons.add,
                          size:18,
                          ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}