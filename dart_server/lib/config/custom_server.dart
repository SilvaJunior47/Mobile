import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:dart_server/apis/client_api.dart';
import 'package:dart_server/apis/product_api.dart';

class CustomServer {
  final ClientApi clientApi;
  final ProductApi productApi;
  CustomServer({required this.clientApi, required this.productApi});
  Future<void> start() async {
    final router = Router();
    router.mount('/clientes', clientApi.router.call);
    router.mount('/produtos', productApi.router.call);
    final handler = Pipeline().addMiddleware(logRequests().call).addHandler(router.call);
    final server = await serve(handler, InternetAddress.anyIPv4, 8080);
    print(
      '🔥 Servidor rodando em http://${server.address.address}:${server.port}',
    );
  }
}
