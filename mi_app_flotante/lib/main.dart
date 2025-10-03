import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      title: 'Sliver App Bar Demo',
      home: CollapsibleAppBarPage(),
    );
  }
}

class CollapsibleAppBarPage extends StatelessWidget {
  const CollapsibleAppBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    // El Scaffold es la estructura principal de la pantalla.
    return Scaffold(
      // 1. Crea un CustomScrollView.
      body: CustomScrollView(
        slivers: <Widget>[
          // 2. Barra de aplicación mejorada.
          SliverAppBar(
            expandedHeight: 250.0,
            floating: true,
            pinned: true,
            snap: true,
            // Usamos un Stack para poner una imagen y un degradado encima.
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Destinos de Viaje',
                style: TextStyle(
                  shadows: [
                    Shadow(blurRadius: 8.0, color: Colors.black54)
                  ],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Imagen de fondo desde una URL.
                  Image.network(
                    'https://picsum.photos/id/1015/800/600',
                    fit: BoxFit.cover,
                  ),
                  // Degradado para que el título sea más legible.
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black54,
                        ],
                        stops: [0.6, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Lista de elementos con un diseño mejorado.
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
                // Usamos ListTile para un look más estándar y limpio.
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${index + 1}'),
                  ),
                  title: Text('Lugar Increíble #${index + 1}'),
                  subtitle: const Text('Descripción breve del destino.'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                );
              },
              childCount: 50, // Aumentamos el número para ver mejor el scroll
            ),
          ),
        ],
      ),
    );
  }
}
