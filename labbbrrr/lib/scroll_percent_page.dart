import 'package:flutter/material.dart';

class ScrollPercentPage extends StatefulWidget {
  const ScrollPercentPage({super.key});

  @override
  State<ScrollPercentPage> createState() => _ScrollPercentPageState();
}

class _ScrollPercentPageState extends State<ScrollPercentPage> {

  double percent = 0;
  String direction = "None";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scroll Percent"),
      ),

      body: NotificationListener<ScrollNotification>(
        onNotification: (scrollInfo) {

          double maxScroll = scrollInfo.metrics.maxScrollExtent;
          double currentScroll = scrollInfo.metrics.pixels;

          setState(() {
            percent = (currentScroll / maxScroll) * 100;
          });

          return true;
        },

        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.blue,
              width: double.infinity,
              child: Text(
                "Scroll: ${percent.toStringAsFixed(1)} %",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: 50,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text("Item ${index + 1}"),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}