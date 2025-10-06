// // import 'package:flutter/material.dart';
// // import 'package:flutter_dotenv/flutter_dotenv.dart';
// // import 'package:google_maps_flutter/google_maps_flutter.dart';

// // class MapScreen extends StatefulWidget {
// //   final String envPath;
// //   const MapScreen({super.key, required this.envPath});

// //   @override
// //   State<MapScreen> createState() => _MapScreenState();
// // }

// // class _MapScreenState extends State<MapScreen> {
// //   double lat = 0;
// //   double lng = 0;
// //   String nombre = 'Ubicación';
// //   bool cargado = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     cargarEnv();
// //   }

// //   Future<void> cargarEnv() async {
// //     await dotenv.load(fileName: widget.envPath);
// //     setState(() {
// //       lat = double.parse(dotenv.env['LAT'] ?? '0');
// //       lng = double.parse(dotenv.env['LNG'] ?? '0');
// //       nombre = dotenv.env['NOMBRE'] ?? 'Ubicación';
// //       cargado = true;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     if (!cargado) {
// //       return const Scaffold(body: Center(child: CircularProgressIndicator()));
// //     }

// //     return Scaffold(
// //       appBar: AppBar(title: Text(nombre)),
// //       body: GoogleMap(
// //         initialCameraPosition: CameraPosition(
// //           target: LatLng(lat, lng),
// //           zoom: 15,
// //         ),
// //         markers: {
// //           Marker(
// //             markerId: const MarkerId('marker1'),
// //             position: LatLng(lat, lng),
// //             infoWindow: InfoWindow(title: nombre),
// //           ),
// //         },
// //         myLocationEnabled: true,
// //         myLocationButtonEnabled: true,
// //         zoomControlsEnabled: true,
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class MapScreen extends StatefulWidget {
//   final String envPath;
//   const MapScreen({super.key, required this.envPath});

//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }

// class _MapScreenState extends State<MapScreen> {
//   double lat = 0;
//   double lng = 0;
//   String nombre = 'Ubicación';
//   String ciudad = '';
//   String pais = '';
//   bool cargado = false;

//   @override
//   void initState() {
//     super.initState();
//     cargarEnv();
//   }

//   Future<void> cargarEnv() async {
//     await dotenv.load(fileName: widget.envPath);
//     setState(() {
//       lat = double.parse(dotenv.env['LAT'] ?? '0');
//       lng = double.parse(dotenv.env['LNG'] ?? '0');
//       nombre = dotenv.env['NOMBRE'] ?? 'Ubicación';
//       ciudad = dotenv.env['CIUDAD'] ?? '';
//       pais = dotenv.env['PAIS'] ?? '';
//       cargado = true;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!cargado) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     return Scaffold(
//       appBar: AppBar(title: Text(nombre), backgroundColor: Colors.teal),
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: LatLng(lat, lng),
//           zoom: 15,
//         ),
//         markers: {
//           Marker(
//             markerId: const MarkerId('marker1'),
//             position: LatLng(lat, lng),
//             infoWindow: InfoWindow(
//               title: nombre,
//               snippet: '$ciudad, $pais', // Información adicional
//             ),
//           ),
//         },
//         myLocationEnabled: true,
//         myLocationButtonEnabled: true,
//         zoomControlsEnabled: true,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  final String envPath;
  const MapScreen({super.key, required this.envPath});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;

  double lat = 0;
  double lng = 0;
  String nombre = 'Ubicación';
  String ciudad = '';
  String pais = '';
  bool cargado = false;

  MapType _mapType = MapType.normal;

  @override
  void initState() {
    super.initState();
    cargarEnv();
  }

  Future<void> cargarEnv() async {
    await dotenv.load(fileName: widget.envPath);
    setState(() {
      lat = double.parse(dotenv.env['LAT'] ?? '0');
      lng = double.parse(dotenv.env['LNG'] ?? '0');
      nombre = dotenv.env['NOMBRE'] ?? 'Ubicación';
      ciudad = dotenv.env['CIUDAD'] ?? '';
      pais = dotenv.env['PAIS'] ?? '';
      cargado = true;
    });
  }

  void _centrarMapa() {
    _mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: LatLng(lat, lng), zoom: 15),
      ),
    );
  }

  void _toggleMapType() {
    setState(() {
      _mapType =
          _mapType == MapType.normal ? MapType.satellite : MapType.normal;
    });
  }

  void _zoomIn() {
    _mapController.animateCamera(CameraUpdate.zoomIn());
  }

  void _zoomOut() {
    _mapController.animateCamera(CameraUpdate.zoomOut());
  }

  @override
  Widget build(BuildContext context) {
    if (!cargado) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          nombre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: (controller) => _mapController = controller,
            initialCameraPosition: CameraPosition(
              target: LatLng(lat, lng),
              zoom: 15,
            ),
            mapType: _mapType,
            markers: {
              Marker(
                markerId: const MarkerId('marker1'),
                position: LatLng(lat, lng),
                infoWindow: InfoWindow(
                  title: nombre,
                  snippet: '$ciudad, $pais',
                ),
              ),
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),

          /// 📝 Información de la ubicación (Tarjeta flotante)
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Card(
              color: Colors.white.withOpacity(0.95),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.place, color: Colors.teal, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nombre,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$ciudad, $pais',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// 🧭 Botones de control flotantes
          Positioned(
            right: 15,
            bottom: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingActionButton(
                  heroTag: 'center',
                  mini: true,
                  onPressed: _centrarMapa,
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.my_location, color: Colors.teal),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: 'zoomIn',
                  mini: true,
                  onPressed: _zoomIn,
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.add, color: Colors.teal),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: 'zoomOut',
                  mini: true,
                  onPressed: _zoomOut,
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.remove, color: Colors.teal),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: 'toggleMap',
                  mini: true,
                  onPressed: _toggleMapType,
                  backgroundColor: Colors.white,
                  child: Icon(
                    _mapType == MapType.normal
                        ? Icons.satellite_alt
                        : Icons.map,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
