import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState()=> _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int selectedindex = 0;
  final List<Widget> _pages = const [
    MyDoors(),
    SharedWithMePage(),
  ];
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Door Bell',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),
      body: _pages[selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        items: const<BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.holiday_village),
            label: 'My Doors'
          ),
          
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: 'Shared with me',
          ),

        ],
        selectedItemColor: Colors.green,
        currentIndex: selectedindex,
        onTap: (index) {
          setState(() {
            selectedindex = index;
          });
        },
      ),
    );
  }
}



class SharedWithMePage extends StatefulWidget {
  const SharedWithMePage({super.key});

  @override
  State<SharedWithMePage> createState() => _SharedWithMePageState();
}

class _SharedWithMePageState extends State<SharedWithMePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text('Shared with me'),
      ),
    );
  }
}

class MyDoors extends StatefulWidget {
  const MyDoors({super.key});

  @override
  State<MyDoors> createState() => MyDoorsPageState();
}

class MyDoorsPageState extends State<MyDoors> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text('My Doors'),
      ),
    );
  }
}