import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf_router/shelf_router.dart';

void main() async {
  final router = Router();

  // Ruta GET /hola
  router.get('/hola', (Request request) {
    return Response.ok('Hola mundo');
  });

  // Opcional: ruta raíz
  router.get('/', (Request request) {
    return Response.ok('API funcionando');
  });

  // Servidor
  final server = await serve(
    router,
    InternetAddress.anyIPv4,
    8080,
  );

  print('Servidor iniciado en http://localhost:${server.port}');
}
