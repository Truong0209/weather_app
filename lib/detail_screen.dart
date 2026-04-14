import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map data;

  DetailScreen({required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(data["name"])),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Nhiệt độ: ${data["main"]["temp"]}°C"),
            Text("Cảm giác: ${data["main"]["feels_like"]}°C"),
            Text("Độ ẩm: ${data["main"]["humidity"]}%"),
            Text("Thời tiết: ${data["weather"][0]["description"]}"),
          ],
        ),
      ),
    );
  }
}