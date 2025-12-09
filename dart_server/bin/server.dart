import 'package:dart_server/config/custom_server.dart';
import 'package:dart_server/dependency_injector/injector.dart';

void main() async {
  Injector.initialize();
  final server = CustomServer(
    clientApi: Injector.getClientApi(),
    productApi: Injector.getProductApi(),
  );
  await server.start();
}
