//Los servicios son para conectar con el backend
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApi {
  //Definimos el endpoint a llamar
  static const String _baseLogin =
      'https://abigailslz.com/apiStudex/routes/login.php';

  //Creamos un objeto para el almacenamiento del token y los datos del ususario, este almacenamiento es en el telefono
  static const _secure = FlutterSecureStorage();

  //Creamos la funcion para conectar el endpoint
  static Future<bool> login({
    required String login,
    required String password,
  }) async {
    //Hacemos la peticion mediante el protocolo http,
    //enviamos cabeceras (Headers), el metodo es post
    //Await: se encarga de esperar a que termine para continuar ejecutando el codigo
    final resultado = await http.post(
      Uri.parse(_baseLogin),
      headers: {
        'Content-type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({'login': login, 'password': password}),
    );

    //Validamos laa respuesta al ejecutar el login
    if (resultado.statusCode < 200 || resultado.statusCode > 300) {
      return false;
    }

    //Obtenemos los datos del token y del usuario de la respuesta a la peticion y lo guardamos en el
    //almacenamiento del telefono(Los datos encryptados)
    final Map<String, dynamic> datos = jsonDecode(resultado.body);
    //Validamos que la respuesta del login sea true
    if (datos["ok"] == true && datos["token"] != null) {
      await _secure.write(key: 'studex_token', value: datos["token"]);
      await _secure.write(key: 'studex_user', value: jsonEncode(datos["user"]));
      return true;
    }

    return false;
  }
}
