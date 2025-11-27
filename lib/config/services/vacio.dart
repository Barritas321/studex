import 'package:flutter/material.dart';

// controlador global del campo de fecha
final fechaN = TextEditingController();

// clase principal que representa la pantalla de edición
class SalaScreen extends StatefulWidget {
  const SalaScreen({super.key});

  @override
  State<SalaScreen> createState() => _SalaScreenState();
}

// clase que maneja el estado (datos, controladores y UI) de la pantalla
class _SalaScreenState extends State<SalaScreen> {
  // función que abre el selector de imágenes (galería)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // vuelve a la pantalla anterior
          },
        ),
        centerTitle: true,
        title: const Text("SALA", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 43, 121, 163),
      ),

      // cuerpo principal de la pantalla
      body: SafeArea(child: Text('Hola xd')),

      // --- BARRA DE NAVEGACIÓN INFERIOR ---
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(
          255,
          43,
          121,
          163,
        ), // color igual que el encabezado
        selectedItemColor: Colors.white, // color del ítem activo
        unselectedItemColor: Colors.white70, // color de los inactivos
        currentIndex:
            1, // marca el segundo ítem (puedes cambiarlo según la pantalla)
        onTap: (index) {
          // aquí se define la navegación entre pantallas
          // por ahora no hace nada, solo reacciona al toque
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Configuración',
          ),
        ],
      ),
    );
  }
}
