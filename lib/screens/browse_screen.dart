import 'package:flutter/material.dart';
import '../models/furniture.dart';
import '../widgets/furniture_card.dart';
import 'productDetails_screen.dart';
import '../services/api_service.dart';

class BrowseScreen extends StatefulWidget {

  final String userId;

  const BrowseScreen({

    super.key,
    required this.userId,

  });

  @override
  State<BrowseScreen> createState() =>
      _BrowseScreenState();
}

class _BrowseScreenState
    extends State<BrowseScreen> {

  List<Furniture> furnitureList = [];

  List<Furniture> filteredList = [];

  bool isLoading = true;

  String selectedCategory = "All";

  final TextEditingController
  searchController =
      TextEditingController();

  @override
  void initState() {

    super.initState();

    fetchProducts();

    searchController.addListener(() {

      filterProducts();

    });
  }

  Future<void> fetchProducts() async {

    try {

      final products =
          await ApiService.getProducts();

      setState(() {

        furnitureList = products;

        filteredList = products;

        isLoading = false;

      });

    } catch(e){

      setState(() {

        isLoading=false;

      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text(
              "Error: $e"
          ),
        ),
      );
    }
  }

  void filterProducts(){

    String query=
        searchController.text
            .toLowerCase();

    setState(() {

      filteredList=
          furnitureList.where((item){

            bool searchMatch=

            item.title
                .toLowerCase()
                .contains(query);

            bool categoryMatch=

                selectedCategory=="All"

                    ||

                    item.category
                        .toLowerCase()

                        ==

                    selectedCategory
                        .toLowerCase();

            return searchMatch &&
                categoryMatch;

          }).toList();

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey[200],

      body: SafeArea(

        child: Padding(

          padding:
              const EdgeInsets.symmetric(
                  horizontal:24
              ),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              const SizedBox(
                  height:10
              ),

              const Text(

                "MyFurni AR",

                style: TextStyle(

                  fontSize:28,

                  fontWeight:
                      FontWeight.bold,

                  color:
                      Colors.indigo,

                ),
              ),

              const SizedBox(
                  height:10
              ),

              /// SEARCH BAR

              Container(

                height: 42,


                decoration:
                    BoxDecoration(

                  borderRadius:
                      BorderRadius.circular(
                          20
                      ),

                  boxShadow:[

                    BoxShadow(

                      color: Colors.black
                          .withOpacity(
                              0.08
                          ),

                      blurRadius:20,

                      offset:
                          const Offset(
                              0,
                              10
                          ),
                    )
                  ],
                ),

                child: TextField(

                  controller:
                      searchController,

                  decoration:
                      InputDecoration(

                    hintText:
                        "Search",

                    prefixIcon:
                        const Icon(
                            Icons.search,
                            size: 18,
                        ),

                    contentPadding:
                        const EdgeInsets.symmetric(
                      vertical: 0,
                    ),

                    filled:true,

                    fillColor:
                        Colors.white,

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                              16
                          ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                  height:15
              ),

              /// CATEGORY LIST

              SizedBox(

                height:35,

                child: ListView(

                  scrollDirection:
                      Axis.horizontal,

                  children: [

                    buildCategory(
                        "All"
                    ),

                    buildCategory(
                        "Chair"
                    ),

                    buildCategory(
                        "Table"
                    ),

                    buildCategory(
                        "Lamp"
                    ),

                    buildCategory(
                        "Sofa"
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height:10
              ),

              /// PRODUCT LIST

              Expanded(

                child: isLoading

                    ?

                const Center(

                  child:
                  CircularProgressIndicator(),

                )

                    :

                filteredList.isEmpty

                    ?

                const Center(

                  child:
                  Text(
                      "No products found"
                  ),
                )

                    :

                ListView.builder(

                  itemCount:
                      filteredList.length,

                  itemBuilder:
                      (context,index){

                    final item=
                        filteredList[index];

                    return FurnitureCard(

                      item:item,

                      onTap:(){

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder:(_)=>

                                ProductDetailsScreen(

                                  item:item,

                                  userId:
                                  widget.userId,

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

  Widget buildCategory(
      String category
      ){

    return Padding(

      padding:
          const EdgeInsets.only(
              right:10
          ),

      child:
      GestureDetector(

        onTap:(){

          setState(() {

            selectedCategory=
                category;

          });

          filterProducts();

        },

        child: Container(

          padding:
              const EdgeInsets.symmetric(

            horizontal:16,

            vertical:6,
          ),

          decoration:
              BoxDecoration(

            color:
            selectedCategory
                ==
                category

                ?

            Colors.indigo

                :

            Colors.white,

            borderRadius:
                BorderRadius.circular(
                    15
                ),
          ),

          child: Text(

            category,

            style:
                TextStyle(

              color:

              selectedCategory
                  ==
                  category

                  ?

              Colors.white

                  :

              Colors.grey,

              fontSize: 14,

            ),
          ),
        ),
      ),
    );
  }
}