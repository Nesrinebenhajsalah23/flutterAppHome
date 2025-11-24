import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:tp1/chatPage.dart';
import 'package:tp1/item_home.dart';
import 'package:tp1/offer_page.dart';
import 'package:tp1/profilePage.dart';
import 'package:tp1/searchPage.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          OfferPage(),
          Expanded(
            child: ListView(children: [ItemHome(), ItemHome(), ItemHome()]),
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeState();
}

class _HomeState extends State<HomePage> {
  int _page = 0;

  List<Widget> list = [Home(), searchPage(), ChatPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(234, 218, 240, 1),
      appBar: AppBar(
        title: Text("Reservation Maison"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: list[_page],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Color.fromRGBO(234, 218, 240, 1),
        items: [
          CurvedNavigationBarItem(child: Icon(Icons.home), label: "Home"),
          CurvedNavigationBarItem(child: Icon(Icons.search), label: "Search"),
          CurvedNavigationBarItem(child: Icon(Icons.message), label: "Chat"),
          CurvedNavigationBarItem(
            child: Icon(Icons.perm_identity),
            label: "Profile",
          ),
        ],
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
      ),
    );
    ;
  }
}
