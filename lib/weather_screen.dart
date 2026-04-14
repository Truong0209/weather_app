import 'package:flutter/material.dart';
import 'weather_service.dart';
import 'detail_screen.dart';

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController controller = TextEditingController();
  final WeatherService service = WeatherService();

  List<String> cities = [
    "Hanoi",
    "Ho Chi Minh",
    "Da Nang",
    "Tokyo",
    "Paris",
    "New York"
  ];

  Map<String, dynamic> weatherData = {};

  @override
  void initState() {
    super.initState();
    loadDefault();
  }

  void loadDefault() async {
    for (var city in cities) {
      var data = await service.fetchWeather(city);
      setState(() {
        weatherData[city] = data;
      });
    }
  }

  void searchCity() async {
    try {
      var data = await service.fetchWeather(controller.text);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetailScreen(data: data),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Không tìm thấy thành phố")),
      );
    }
  }

  IconData getWeatherIcon(String main) {
    switch (main.toLowerCase()) {
      case "clouds":
        return Icons.cloud;
      case "rain":
        return Icons.grain;
      case "clear":
        return Icons.wb_sunny;
      default:
        return Icons.cloud;
    }
  }

  Widget buildItem(String city) {
    var data = weatherData[city];
    if (data == null) return SizedBox();

    String weather = data["weather"][0]["main"];
    double temp = data["main"]["temp"];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 5,
            offset: Offset(2, 4),
          )
        ],
      ),
      child: ListTile(
        leading: Icon(
          getWeatherIcon(weather),
          color: Colors.white,
          size: 30,
        ),
        title: Text(
          city,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          weather,
          style: TextStyle(color: Colors.white70),
        ),
        trailing: Text(
          "${temp.toStringAsFixed(1)}°C",
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailScreen(data: data),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEAF6FF),
      appBar: AppBar(
        title: Text("2224802010755_Dự báo thời tiết"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          // 🔍 SEARCH BOX
          Container(
            margin: EdgeInsets.all(15),
            padding: EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 5)
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Nhập tên thành phố...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.blue),
                  onPressed: searchCity,
                )
              ],
            ),
          ),

          // 📍 TITLE
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Thành phố nổi bật",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          SizedBox(height: 10),

          // 📋 LIST
          Expanded(
            child: ListView(
              children: cities.map((e) => buildItem(e)).toList(),
            ),
          )
        ],
      ),
    );
  }
}