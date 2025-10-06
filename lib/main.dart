// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:google_maps_flutter/google_maps_flutter.dart';

// // // // // void main() {
// // // // //   runApp(const MyApp());
// // // // // }

// // // // // class MyApp extends StatelessWidget {
// // // // //   const MyApp({super.key});

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return MaterialApp(
// // // // //       home: Scaffold(
// // // // //         appBar: AppBar(title: const Text('Mapa Flutter')),
// // // // //         body: const MapaWidget(),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // class MapaWidget extends StatefulWidget {
// // // // //   const MapaWidget({super.key});

// // // // //   @override
// // // // //   State<MapaWidget> createState() => _MapaWidgetState();
// // // // // }

// // // // // class _MapaWidgetState extends State<MapaWidget> {
// // // // //   final CameraPosition _initialPosition = const CameraPosition(
// // // // //     target: LatLng(-16.5, -68.1), // Ejemplo: La Paz, Bolivia
// // // // //     zoom: 12,
// // // // //   );

// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return GoogleMap(
// // // // //       initialCameraPosition: _initialPosition,
// // // // //       myLocationEnabled: true,
// // // // //       myLocationButtonEnabled: true,
// // // // //       zoomControlsEnabled: true,
// // // // //     );
// // // // //   }
// // // // // }

// // // // import 'package:flutter/material.dart';
// // // // import 'package:google_maps_flutter/google_maps_flutter.dart';
// // // // import 'package:flutter_dotenv/flutter_dotenv.dart';

// // // // Future<void> main() async {
// // // //   WidgetsFlutterBinding.ensureInitialized();

// // // //   // Cargar el archivo .env deseado
// // // //   //await dotenv.load(fileName: "assets/.env.home");
// // // //   await dotenv.load(fileName: "assets/.env.oficina");

// // // //   runApp(const MyApp());
// // // // }

// // // // class MyApp extends StatelessWidget {
// // // //   const MyApp({super.key});

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return MaterialApp(
// // // //       debugShowCheckedModeBanner: false,
// // // //       home: Scaffold(
// // // //         appBar: AppBar(title: const Text('Mapa Flutter')),
// // // //         body: const MapaWidget(),
// // // //       ),
// // // //     );
// // // //   }
// // // // }

// // // // class MapaWidget extends StatefulWidget {
// // // //   const MapaWidget({super.key});

// // // //   @override
// // // //   State<MapaWidget> createState() => _MapaWidgetState();
// // // // }

// // // // class _MapaWidgetState extends State<MapaWidget> {
// // // //   late final double lat;
// // // //   late final double lng;
// // // //   late final String nombre;

// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     // Leer variables desde .env
// // // //     lat = double.parse(dotenv.env['LAT'] ?? '0');
// // // //     lng = double.parse(dotenv.env['LNG'] ?? '0');
// // // //     nombre = dotenv.env['NOMBRE'] ?? 'Ubicación';
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return GoogleMap(
// // // //       initialCameraPosition: CameraPosition(target: LatLng(lat, lng), zoom: 15),
// // // //       markers: {
// // // //         Marker(
// // // //           markerId: const MarkerId('marker1'),
// // // //           position: LatLng(lat, lng),
// // // //           infoWindow: InfoWindow(title: nombre),
// // // //         ),
// // // //       },
// // // //       myLocationEnabled: true,
// // // //       myLocationButtonEnabled: true,
// // // //       zoomControlsEnabled: true,
// // // //     );
// // // //   }
// // // // }

// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_dotenv/flutter_dotenv.dart';
// // // import 'package:google_maps_flutter/google_maps_flutter.dart';

// // // void main() async {
// // //   WidgetsFlutterBinding.ensureInitialized();
// // //   runApp(const MyApp());
// // // }

// // // class MyApp extends StatelessWidget {
// // //   const MyApp({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return MaterialApp(
// // //       debugShowCheckedModeBanner: false,
// // //       title: 'Selector de Ubicación',
// // //       theme: ThemeData(primarySwatch: Colors.blue),
// // //       home: const HomeScreen(),
// // //     );
// // //   }
// // // }

// // // // Pantalla de lista de ubicaciones
// // // class HomeScreen extends StatelessWidget {
// // //   const HomeScreen({super.key});

// // //   // Lista de archivos .env
// // //   final List<Map<String, String>> ubicaciones = const [
// // //     {'nombre': 'Casa', 'archivo': 'assets/.env.home'},
// // //     {'nombre': 'Oficina', 'archivo': 'assets/.env.oficina'},
// // //   ];

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(title: const Text('Selecciona Ubicación')),
// // //       body: ListView.builder(
// // //         itemCount: ubicaciones.length,
// // //         itemBuilder: (context, index) {
// // //           final item = ubicaciones[index];
// // //           return ListTile(
// // //             title: Text(item['nombre']!),
// // //             trailing: const Icon(Icons.arrow_forward),
// // //             onTap: () {
// // //               Navigator.push(
// // //                 context,
// // //                 MaterialPageRoute(
// // //                   builder: (context) => MapaScreen(envPath: item['archivo']!),
// // //                 ),
// // //               );
// // //             },
// // //           );
// // //         },
// // //       ),
// // //     );
// // //   }
// // // }

// // // // Pantalla que muestra el mapa
// // // class MapaScreen extends StatefulWidget {
// // //   final String envPath;
// // //   const MapaScreen({super.key, required this.envPath});

// // //   @override
// // //   State<MapaScreen> createState() => _MapaScreenState();
// // // }

// // // class _MapaScreenState extends State<MapaScreen> {
// // //   double lat = 0;
// // //   double lng = 0;
// // //   String nombre = 'Ubicación';
// // //   bool cargado = false;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     cargarEnv();
// // //   }

// // //   Future<void> cargarEnv() async {
// // //     await dotenv.load(fileName: widget.envPath);
// // //     setState(() {
// // //       lat = double.parse(dotenv.env['LAT'] ?? '0');
// // //       lng = double.parse(dotenv.env['LNG'] ?? '0');
// // //       nombre = dotenv.env['NOMBRE'] ?? 'Ubicación';
// // //       cargado = true;
// // //     });
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     if (!cargado) {
// // //       return const Scaffold(body: Center(child: CircularProgressIndicator()));
// // //     }

// // //     return Scaffold(
// // //       appBar: AppBar(title: Text(nombre)),
// // //       body: GoogleMap(
// // //         initialCameraPosition: CameraPosition(
// // //           target: LatLng(lat, lng),
// // //           zoom: 15,
// // //         ),
// // //         markers: {
// // //           Marker(
// // //             markerId: const MarkerId('marker1'),
// // //             position: LatLng(lat, lng),
// // //             infoWindow: InfoWindow(title: nombre),
// // //           ),
// // //         },
// // //         myLocationEnabled: true,
// // //         myLocationButtonEnabled: true,
// // //         zoomControlsEnabled: true,
// // //       ),
// // //     );
// // //   }
// // // }

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:maps_demo/ui/map_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Selector de Ubicación',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   List<Map<String, String>> ubicaciones = [];

//   @override
//   void initState() {
//     super.initState();
//     cargarUbicaciones();
//   }

//   Future<void> cargarUbicaciones() async {
//     final String data = await rootBundle.loadString('assets/manifest.json');
//     final List<dynamic> jsonResult = json.decode(data);
//     setState(() {
//       ubicaciones = jsonResult.map((e) => Map<String, String>.from(e)).toList();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Selecciona Ubicación')),
//       body: ListView.builder(
//         itemCount: ubicaciones.length,
//         itemBuilder: (context, index) {
//           final item = ubicaciones[index];
//           return ListTile(
//             title: Text(item['nombre']!),
//             trailing: const Icon(Icons.arrow_forward),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => MapScreen(envPath: item['archivo']!),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:maps_demo/ui/map_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Selector de Ubicación',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, String>> ubicaciones = [];

  @override
  void initState() {
    super.initState();
    cargarUbicaciones();
  }

  Future<void> cargarUbicaciones() async {
    final String data = await rootBundle.loadString('assets/manifest.json');
    final List<dynamic> jsonResult = json.decode(data);
    setState(() {
      ubicaciones = jsonResult.map((e) => Map<String, String>.from(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Selecciona Ubicación',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 4,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.map, size: 30, color: Colors.blue),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Menú Principal',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Acerca de'),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Selector de Ubicación',
                  applicationVersion: '1.0.0',
                  applicationIcon: const Icon(Icons.map),
                  children: [
                    const Text(
                      'Aplicación demo para mostrar ubicaciones en un mapa.',
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      body:
          ubicaciones.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: ubicaciones.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = ubicaciones[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 16,
                      ),
                      leading: const Icon(Icons.place, color: Colors.blue),
                      title: Text(
                        item['nombre'] ?? 'Ubicación sin nombre',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(item['archivo'] ?? ''),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                    MapScreen(envPath: item['archivo']!),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
    );
  }
}
