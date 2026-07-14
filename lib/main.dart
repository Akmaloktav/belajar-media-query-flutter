import 'dart:math';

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
        useMaterial3: true,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQueryHeight = MediaQuery.of(context).size.height;
    final mediaQueryWidth = MediaQuery.of(context).size.width;
    final myAppBar = AppBar(title: Text("Media Query"),);
    final bodyHeight = mediaQueryHeight - myAppBar.preferredSize.height - MediaQuery.of(context).padding.top;

    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: myAppBar,
      body: Center(
        child: (isLandscape) ?
        Column(
          children: [
            Container(
              height: bodyHeight * 0.5,
              width: mediaQueryWidth,
              color: Colors.blue,
            ),
            Container(
              height: bodyHeight * 0.5,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10
                  ),
                itemCount: 20,
                itemBuilder: (context, index) {
                return GridTile(
                  child: Container(
                    color: Color.fromARGB(Random().nextInt(256), Random().nextInt(256), Random().nextInt(256), Random().nextInt(256)),
                    child: Center(
                      child: Text("Halo Semua..."),
                    ),
                  ),
                );
              }),
            )
          ],
        )
        :
        Column(
          children: [
            Container(
              height: bodyHeight * 0.3,
              width: mediaQueryWidth,
              color: Colors.blue,
            ),
            Container(
              height: bodyHeight * 0.7,
              color: Colors.green,
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.star),
                  title: Text("Halo Semua..."),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
