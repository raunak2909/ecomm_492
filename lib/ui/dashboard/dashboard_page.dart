import 'package:flutter/material.dart';

import 'nav_pages/nav_home_page.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List<Widget> navPages = [
    NavHomePage(),

    /// products
    NavHomePage(),

    /// fav
    NavHomePage(),

    /// home
    NavHomePage(),

    /// cart
    NavHomePage(),

    /// profile
  ];

  int selectedNavIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      extendBody: true,
      body: navPages[selectedNavIndex],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SizedBox(
        width: 70,
        height: 70,
        child: FloatingActionButton(
          onPressed: (){

        },
          backgroundColor: Colors.deepOrangeAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50)
          ), child: Icon(Icons.home_outlined, color: Colors.white,),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 7,
        shape: CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {
                selectedNavIndex = 0;
                setState(() {});
              },
              icon: Icon(
                selectedNavIndex == 0
                    ? Icons.menu_open_rounded : Icons.menu_open_outlined,
                color: selectedNavIndex == 0
                    ? Colors.deepOrangeAccent
                    : Colors.black26,
                size: 30,
              ),
            ),
            IconButton(
              onPressed: () {
                selectedNavIndex = 1;
                setState(() {});
              },
              icon: Icon(
                selectedNavIndex == 1
                    ? Icons.favorite : Icons.favorite_border_outlined,
                color: selectedNavIndex == 1
                    ? Colors.deepOrangeAccent
                    : Colors.black26,
                size: 30,
              ),
            ),
            SizedBox(
              width: 50,
            ),
            IconButton(
              onPressed: () {
                selectedNavIndex = 3;
                setState(() {});
              },
              icon: Icon(
                selectedNavIndex == 3
                    ? Icons.shopping_cart : Icons.shopping_cart_outlined,
                color: selectedNavIndex == 3
                    ? Colors.deepOrangeAccent
                    : Colors.black26,
                size: 30,
              ),
            ),
            IconButton(
              onPressed: () {
                selectedNavIndex = 4;
                setState(() {});
              },
              icon: Icon(
                selectedNavIndex == 4
                    ? Icons.account_circle : Icons.account_circle_outlined,
                color: selectedNavIndex == 4
                    ? Colors.deepOrangeAccent
                    : Colors.black26,
                size: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
