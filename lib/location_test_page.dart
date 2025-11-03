import 'package:flutter/material.dart';
import 'package:location/location.dart';

class LocationTestPage extends StatefulWidget {
  @override
  _LocationTestPageState createState() => _LocationTestPageState();
}

class _LocationTestPageState extends State<LocationTestPage> {
  String _locationText = "Aguardando...";

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    Location location = Location();

    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        setState(() => _locationText = "Serviço de localização desativado");
        return;
      }
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        setState(() => _locationText = "Permissão negada");
        return;
      }
    }

    final locData = await location.getLocation();
    setState(() => _locationText =
        "Lat: ${locData.latitude}, Lon: ${locData.longitude}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Location Package")),
      body: Center(child: Text(_locationText)),
    );
  }
}
