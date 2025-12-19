import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
   int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
     HomePage(),
  SearchPage(),
  ProfilePage(),
  ];
  void _onItemTapped(int index){
    setState(() {
      _selectedIndex= index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Bottom Navigation'),
        ),
        body: Center(
          child: _widgetOptions.elementAt(_selectedIndex),
        ), // Center
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.blue,
          onTap: _onItemTapped,
        ), // BottomNavigationBar
      ), // Scaffold
    ); // MaterialApp
  }
}
 class HomePage extends StatelessWidget{
  const  HomePage({super.key});
  
  Null get width => null;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Home',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Image.network(
            'https://cdn.pixabay.com/photo/2015/12/28/02/58/home-1110868_1280.png',
            width : 150,
            height: 150,
          ), 
        ],
      ), 
    ); 
  }
}
 class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'SearchPage',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Image.network(
            'https://cdn.pixabay.com/photo/2018/04/18/18/56/look-for-3331255_1280.png',
            width: 150,
            height: 150,
          ), // Image.network
        ],
      ), // Column
    ); // Center
  }
} 
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Image.network(
            'https://cdn.pixabay.com/photo/2019/08/11/18/59/icon-4399701_1280.png',
            width: 150,
            height: 150,
          ), // Image.network
        ],
      ), // Column
    ); // Center
  }
}