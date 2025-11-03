import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class GeolocatorTestPage extends StatefulWidget {
  @override
  _GeolocatorTestPageState createState() => _GeolocatorTestPageState();
}

class _GeolocatorTestPageState extends State<GeolocatorTestPage> {
  String _locationText = "Aguardando...";

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    var status = await Permission.location.request();
    if (status.isDenied || status.isPermanentlyDenied) {
      setState(() => _locationText = "Permissão negada");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() => _locationText =
        "Lat: ${position.latitude}, Lon: ${position.longitude}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Geolocator + Permission Handler")),
      body: Center(child: Text(_locationText)),
    );
  }
}
