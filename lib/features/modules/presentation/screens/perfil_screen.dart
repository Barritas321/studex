import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:studex/config/services/perfil_services.dart';

class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  //Definimos el tab (Opcion del menu)
  int _tabActual = 0;

  //Definimos el controlador para el modelo 3D
  final Flutter3DController _avatarCtrl = Flutter3DController();

  //Definimos la ruta donde se encuentra el avatar
  final String avatarGlb = 'assets/avatar/Avatar_ivan.glb';

  //Definimos un timer (tiempo) de animacion
  Timer? _finalTimer;

  //DEFINIMOS VARIABLES PARA EL MANEJO DE LOS DATOS DEL USUARIO
  Map<String, dynamic>? _user;
  bool _loading = true;
  String? _error;

  @override
  //Creamos el metodo initState para manejar el estado de la pantalla
  //y cargar el modelo en 3D
  void initState() {
    super.initState();

    //LLAMAMOS AL METODO PARA CARGAR LOS DATOS DE PERFIL
    _loadPerfil();

    //Configuramos que el avatar se ejecute en automatico con su animacion
    try {
      _avatarCtrl.onModelLoaded.addListener(() {
        //Cuando escuchamos "" que el modelo se carga validamos recibirlo y si tiene animacion lo ejecutamos
        if (_avatarCtrl.onModelLoaded.value == true) {
          //Ejecuto el metodo de "play"
          _playAnimacion();
        }
      });
    } catch (_) {
      //Si no existe el modelo no muestra nada
    }

    //Si ponemos un tiempo para ejecutar el play de la animacion
    _finalTimer = Timer(const Duration(milliseconds: 700), _playAnimacion);
  }

  //TODO : CARGAR INFORMACION DE PERFIL DE USUARIO
  Future<void> _loadPerfil() async {
    try {
      //1. Llamamos al servicio para ejecutar el metodo para cargar el perfil
      final datos = await PerfilService.getPerfil();
      //2. Validamos que este la pantalla montada
      if (!mounted) return;
      //3. Actualizamos la interfaz con os nuevos valores
      setState(() {
        _user = datos;
        _loading = false;
        if (datos == null) {
          _error = "No se pudo obtener el perfil";
        }
      });
    } catch (error) {
      //Validamos que este "montada" la pantalla
      if (!mounted) return;
      //Si esta la pantalla actualizamos el estado de la app y mostramos el error
      setState(() {
        _error = 'Error: $error';
        _loading = false;
      });
    }
  }

  //Creamos el metodo para ejecutar la animacion
  void _playAnimacion() {
    try {
      _avatarCtrl.playAnimation();
      _avatarCtrl.startRotation(rotationSpeed: 12);
      _avatarCtrl.setCameraOrbit(0, 80, 190);
    } catch (error) {
      debugPrint('Error al ejecutar animacion $error');
    }
  }

  //Metodo para detener el timer
  @override
  void detener() {
    _finalTimer?.cancel();
    super.dispose();
  }

  //

  @override
  Widget build(BuildContext context) {
    //TODO: OBTENER LA INFORMACIÓN DEL USUARIO

    //1. Manejar la pantalla de carga
    if (_loading) {
      //Si la pantalla esta cargando
      return Scaffold(
        body: SafeArea(child: Center(child: CircularProgressIndicator())),
      );
    }

    //2. MANEJAMOS LOS LOS ERRORES
    //Si hubo un error, muestra un mensaje
    if (_error != null) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                _error!, //El signo ! indica que lo use como String
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ),
      );
    }

    //=========== CARGAR DATOS DEL USUARIO ===================
    final u =
        _user ??
        {}; // Si _user viene vacio ENTONCES tomalo como un json vacio {}, ?? = "Entonces".

    //Declaramos todos los campos recibidos y los validamos
    final nombre = (u["nombre"] ?? '') as String;
    final apellidoPaterno = (u["apellido_paterno"] ?? '') as String;
    final apellidoMaterno = (u["apellido_materno"] ?? '') as String;
    final apodo = (u["apodo"] ?? '') as String;
    final nombreGrupo = (u["nombre_grupo"] ?? '') as String;
    final nombreGrupoAbr = (u["grupo_abreviatura"] ?? '') as String;
    final nombreCarrera = (u["nombre_carrera"] ?? '') as String;
    final fechaNacimiento = (u["fecha_nacimiento"] ?? '').toString();
    final cuatrimestre = ((u["cuatrimestre"] ?? 1) as num).toInt();

    //Validamos el cuatrimestre para ser usado en la barra de progreso
    final progreso = cuatrimestre / 10.0;
    //Validamos que el cuatrimestre se ponga en pantalla como 01,02...
    final cuatrimestreLabel = cuatrimestre.toString().padLeft(2, '0');

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            //CABECERA
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    //Encabezado perfil
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 19,
                      ),
                      child: Text(
                        'data',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //NOMBRE Y MODELO EN 3D
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$nombre $apellidoPaterno $apellidoMaterno',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    //Espacio
                    SizedBox(height: 8),
                    //Avatar
                    SizedBox(
                      height: 260,
                      child: Flutter3DViewer(
                        src: avatarGlb,
                        controller: _avatarCtrl,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //CUATRIMESTRE + PROGRESO
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          cuatrimestreLabel,
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 36,
                            height: 1.0,
                          ),
                        ),

                        SizedBox(height: 2),
                        Text(
                          'cuatrimestre',
                          style: TextStyle(color: Colors.green, fontSize: 15),
                        ),
                      ],
                    ),

                    //Espacio horizontal
                    SizedBox(width: 18),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(4),
                        child: LinearProgressIndicator(
                          value: progreso,
                          minHeight: 8,
                          backgroundColor: Colors.grey,
                          valueColor: AlwaysStoppedAnimation(Colors.green),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //DATOS PERSONALES
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 22, 24, 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),

                    SizedBox(width: 16),
                    Column(
                      children: [
                        Text(
                          'DATOS',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'PERSONALES',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            //DATOS DEL PERFIL
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 24,
                  vertical: 6,
                ),
                child: Column(
                  children: [
                    _informacionFila(label: 'Nombre', value: '$nombre'),
                    _informacionFila(label: 'Carrera', value: nombreCarrera),
                    _informacionFila(label: 'Grupo', value: nombreGrupoAbr),
                    _informacionFila(label: 'Cumpleaños',value: fechaNacimiento),   
                   
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      //MENU
      /*onDestinationSelected
      se ejecuta cuando el ussuario toca una pestaña
      i= es el numero del boton (0,1,2...)
      setState = Actualiza el estado de la aplicacion y marca la nueva pestaña como eleccionada*/
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabActual,
        onDestinationSelected: (i) => setState(() => _tabActual = i),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.person),
            label: 'Escuela',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.person),
            label: 'Sala',
          ),
        ],
      ),
    );
  }
}

//WIDGET PERSONALIZADO PARA PINTAR LA INFORMACION DEL PERFIL
class _informacionFila extends StatelessWidget {
  //Declaramos los parametros obligatorios a recibir
  const _informacionFila({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext Context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 86,
            child: Text(
              label,
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ),
          SizedBox(width: 10),
          Expanded(child: Text(value, style: TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
