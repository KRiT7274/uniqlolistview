import 'package:material_ui/material_ui.dart';
import 'model/Uniqlo.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('UniqloApp'), centerTitle: true),
        body: SafeArea(
          child: Container(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Card(
                  child: Column( // Column widget to display image and title vertically
                    children: [
                      Image.asset(Uniqlo.samples[index].imageUrl),
                      Text(Uniqlo.samples[index].title),
                    ],
                  ), // Column
                ); // Card
              },
              itemCount: Uniqlo.samples.length, // 3
            ), // ListView.builder
          ), // Container
        ), // SafeArea
      ), // Scaffold
    ); // MaterialApp
  }
}