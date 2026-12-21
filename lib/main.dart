import 'package:flutter/material.dart';

void main() => runApp(const KeiversiApp());

class KeiversiApp extends StatelessWidget {
  const KeiversiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KEIVERsi KTESP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0E14),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00E5FF),
          secondary: Color(0xFFFFC107),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_Module> _modules = [
    _Module('K-Telefonía', 'Diagnóstico y flasheo (libimobiledevice, ADB)', Icons.phone_android),
    _Module('K-Automotriz', 'OBD2, escáneres Bluetooth, códigos DTC', Icons.directions_car),
    _Module('K-Aire', 'HVAC, refrigerantes, carga térmica', Icons.ac_unit),
    _Module('K-Color', 'ColorScan, espectrofotómetro, fórmulas OEM', Icons.palette),
    _Module('K-Pulido', 'Detección de rayón, RPM, compuestos', Icons.brightness_high),
    _Module('K-Resina', 'Planos de vertido, geometría áurea', Icons.layers),
    _Module('K-PC', 'Diagnóstico y reparación de hardware', Icons.computer),
    _Module('KST', 'Movilidad universal (patines a aviones)', Icons.route),
    _Module('K Roads Control', 'Malla hexagonal, fiscalización de rutas', Icons.map),
    _Module('KLX', 'Token mesh, transacciones peer-to-peer', Icons.token),
    _Module('KSHIELD', 'Defensa fractal de 9 capas', Icons.shield),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KEIVERsi KTESP'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0A0E14),
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: _modules.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final m = _modules[i];
          return Card(
            color: const Color(0xFF131A24),
            child: ListTile(
              leading: Icon(m.icon, color: const Color(0xFF00E5FF)),
              title: Text(m.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(m.desc, style: const TextStyle(color: Colors.white54)),
              trailing: const Icon(Icons.chevron_right, color: Colors.white24),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ModuleScreen(module: m)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Module {
  final String name;
  final String desc;
  final IconData icon;
  const _Module(this.name, this.desc, this.icon);
}

class ModuleScreen extends StatelessWidget {
  final _Module module;
  const ModuleScreen({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(module.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(module.icon, size: 64, color: const Color(0xFF00E5FF)),
            const SizedBox(height: 16),
            Text(module.desc, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            const Text('Módulo en construcción', style: TextStyle(color: Colors.white38)),
          ],
        ),
      ),
    );
  }
}
