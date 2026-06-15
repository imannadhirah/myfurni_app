import 'package:flutter/material.dart';

import '../models/furniture.dart';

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

                  const SizedBox(height: 12),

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