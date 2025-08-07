import 'package:flutter/material.dart';

void main() {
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
      ),
      home: const MyHomePage(),
    );
  }
}

final List<String> items = List<String>.generate(100, (i) => 'Item ${i + 1}');

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key}); //

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter6'),
        backgroundColor: Colors.blue,
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 3 / 2,
        ),
        itemCount: items.length,
        itemBuilder: (BuildContext context, int idx) {
          return Container(
            color: Colors.teal[100 + (idx % 6) * 100],
            child: Center(
              child: Text(
                'Item ($idx)',
                style: TextStyle(fontSize: 20), // ปรับขนาดฟอนต์ตรงนี้
              ),
            ),
          );
        },
      ),
    );
  }
}
