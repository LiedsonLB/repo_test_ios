import 'package:flutter/material.dart';
import 'package:location/location.dart';

class LocationTestPage extends StatefulWidget {
  @override
  _LocationTestPageState createState() => _LocationTestPageState();
}

class _LocationTestPageState extends State<LocationTestPage> {
  String _locationText = "Aguardando...";
  Location location = Location();

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        setState(() => _locationText = "Serviço de localização desativado");
        return;
      }
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied ||
        permissionGranted == PermissionStatus.deniedForever) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted &&
          permissionGranted != PermissionStatus.grantedLimited) {
        setState(() => _locationText = "Permissão negada");
        return;
      }
    }

    // ✅ Ativa o modo de background
    await location.enableBackgroundMode(enable: true);

    // ✅ Atualiza continuamente a posição
    location.onLocationChanged.listen((locData) {
      setState(() {
        _locationText =
            "Lat: ${locData.latitude?.toStringAsFixed(5)}, Lon: ${locData.longitude?.toStringAsFixed(5)}";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Location Package - Background")),
      body: Center(
        child: Text(
          _locationText,
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
