import 'dart:convert';
import 'package:flutter/material.dart';
import 'pizza.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String pizzaString = '';

  @override
  void initState() {
    super.initState();
    readJsonFile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('JSON')),
      body: Container(
        child: FutureBuilder(
          future: readJsonFile(),
          builder: (BuildContext context, AsyncSnapshot<List<Pizza>> pizzas) {
            if (pizzas.hasData) {
              return ListView.builder(
                itemCount: pizzas.data!.length,
                itemBuilder: (BuildContext context, int position) {
                  return ListTile(
                    title: Text(pizzas.data![position].pizzaName),
                    subtitle: Text(
                      pizzas.data![position].description +
                          ' - €' +
                          pizzas.data![position].price.toString(),
                    ),
                  );
                },
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }

  Future<List<Pizza>> readJsonFile() async {
    // Read the JSON file from assets
    String myString = await DefaultAssetBundle.of(
      context,
    ).loadString('assets/pizzalist.json');

    // Convert JSON string to List of Maps
    List myMap = jsonDecode(myString);

    // Convert each Map to a Pizza object
    List<Pizza> myPizzas = [];
    myMap.forEach((dynamic pizza) {
      Pizza myPizza = Pizza.fromJson(pizza);
      myPizzas.add(myPizza);
    });

    return myPizzas;
  }
}
