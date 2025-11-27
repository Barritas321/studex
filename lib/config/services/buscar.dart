import 'package:flutter/material.dart';

//Pantalla principal que muestra el listado de alumnos
class ListaAlumnosScreen extends StatelessWidget {
  const ListaAlumnosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Encabezado superior
      appBar: AppBar(
        backgroundColor: const Color(0xFF2B79A3), // Color azul del encabezado
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //Botón con flecha para volver atrás
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),

            //Título principal de la pantalla
            const Text(
              "LISTA DE ALUMNOS",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),

            //Selector de grupo
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                "DSM04-A",
                style: TextStyle(
                  color: Color(0xFF2B79A3),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),

      //Cuerpo principal de la pantalla
      body: Column(
        children: [
          //Barra de búsqueda
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (value) {}, //Esto es para filtrar la lista
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Buscar...",
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          //Lista de alumnos
          Expanded(
            child: ListView.builder(
              itemCount: 10, // Número de alumnos que se mostrarán
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  color: Colors.grey[100],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFF2B79A3),
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(
                      "Alumno ${index + 1}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: const Text("Matrícula: 2025XYZ123"),
                    trailing: const Icon(Icons.more_vert, color: Colors.grey),
                    onTap: () {
                      // Aquí se pueden abrir los detalles del alumno
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),

      //Barra inferior de navegación
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF2B79A3),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 1,
        onTap: (index) {
          // Aquí es la parte de abajo donde se podria cambiar de pantalla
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
