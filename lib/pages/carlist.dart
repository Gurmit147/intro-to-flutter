import 'package:flutter/material.dart';

class Carlist extends StatefulWidget {
  @override
  _CarlistState createState() => _CarlistState();
}

class _CarlistState extends State<Carlist> {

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
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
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
    );
  }
}