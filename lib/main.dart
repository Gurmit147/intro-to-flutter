import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {

  final List<Map<String, dynamic>> cararray = [
    {'name': 'Camry', 'model': 'Toyota', 'year': 2020, 'image': 'assets/camry.jpg'},
    {'name': 'Accord', 'model': 'Honda', 'year': 2019, 'image': 'assets/accord.jpg'},
    {'name': 'City', 'model': 'Honda', 'year': 2021, 'image': 'assets/city.jpg'},
    {'name': 'Civic', 'model': 'Honda', 'year': 2018, 'image': 'assets/civic.jpg'},
    {'name': 'Corolla', 'model': 'Toyota', 'year': 2018, 'image': 'assets/corolla.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Car App'),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Column(
      children: [

        Text(
          'Car List',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 12),

        for (var car in cararray)
          Card(
            elevation: 2,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                Image.asset(
                  car['image'],
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                ListTile(
                  title: Text(car['name']),
                  subtitle: Text('${car['model']} - ${car['year']}'),
                ),
              ],
            ),
          ),

      ],
    ),
  ),
),


      bottomNavigationBar: BottomAppBar(
        child: Container(
          height: 50,
          color: Colors.blue,
          child: Center(
            child: Text(
              'Footer',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

    

      
      
      