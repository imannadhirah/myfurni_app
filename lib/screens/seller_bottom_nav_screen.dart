import 'package:flutter/material.dart';
import 'seller_browse_screen.dart';
import 'profile_screen.dart';

class SellerMainScreen extends StatefulWidget {

  final String userId;

  const SellerMainScreen({

    super.key,

    required this.userId,
  });

  @override
  State<SellerMainScreen> createState() =>
      _MainScreenState();
}

class _MainScreenState
    extends State<SellerMainScreen> {

  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {

    super.initState();

    _pages = [

      SellerProductScreen(
        sellerId: widget.userId,
      ),


      ProfilePageScreen(
        userId: widget.userId,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey[200],

      body: _pages[_selectedIndex],

      bottomNavigationBar: Container(

        margin:
            const EdgeInsets.fromLTRB(
                20, 0, 20, 20),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
              BorderRadius.circular(30),

          boxShadow: [

            BoxShadow(

              color: Colors.black
                  .withOpacity(0.08),

              blurRadius: 20,

              offset:
                  const Offset(0, 10),
            ),
          ],
        ),

        child: ClipRRect(

          borderRadius:
              BorderRadius.circular(30),

          child: BottomNavigationBar(

            backgroundColor:
                Colors.white,

            elevation: 0,

            selectedItemColor:
                Colors.indigo,

            unselectedItemColor:
                Colors.grey,

            showSelectedLabels: false,

            showUnselectedLabels: false,

            currentIndex:
                _selectedIndex,

            onTap: (index) {

              setState(() {

                _selectedIndex = index;
              });
            },

            items: const [

              BottomNavigationBarItem(

                icon: Icon(Icons.home),

                label: "Home",
              ),


              BottomNavigationBarItem(

                icon: Icon(Icons.person),

                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}