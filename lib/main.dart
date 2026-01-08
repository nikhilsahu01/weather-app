import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'services/weather_service.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       debugShowCheckedModeBanner: false,
       title: 'Weather App',
        home: WeatherHomePage(),
     );
  }
}
class WeatherHomePage extends StatefulWidget{
  @override
  State<WeatherHomePage> createState() {
    return _WeatherHomePage();
  }
}
class _WeatherHomePage extends State<WeatherHomePage>{

  final TextEditingController _cityController = TextEditingController();
  final WeatherService _weatherService = WeatherService();
  
  double? _temperature;
  bool _isLoading = false;
  String _error = '';
  
  Future<void> _getWeather() async{
    setState(() {
      _isLoading = true;
      _error = '';
    });
    
    try{
      final temp = await _weatherService.getTemperature(_cityController.text);
      
      setState(() {
        _temperature = temp;
      });
    } catch (e){
      setState(() {
        _error = 'City not Found';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        title: Text('Weather App', style: TextStyle(color: Colors.white,
        fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF0F2027),

      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ]
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            children: [

              SizedBox(height: 30),

              TextField(
                controller: _cityController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Enter City Name',
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: _getWeather,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 12,
                    ),
                  ),
                  child: Text('Get Weather', style:
                    TextStyle(fontSize: 18),
                  ),
              ),

              SizedBox(height: 40,),

              if(_isLoading)
                CircularProgressIndicator(color: Colors.white),

              if(_temperature != null)

                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 10,

                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(Icons.cloud, size: 60, color: Colors.blue,),

                        SizedBox(height: 10,),

                        Text('Temperature: ${_temperature!.toStringAsFixed(1)}°C', style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5),

                        Text('Current Temperature', style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),

              if(_error.isNotEmpty)
                Text(_error, style: TextStyle(

                    color: Colors.red, fontSize: 16),
                ),
            ],
          ),
        ),
      ),
    );
  }
}