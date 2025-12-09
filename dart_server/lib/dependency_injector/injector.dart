import 'package:dart_server/infra/mysql_db_configuration.dart';
import 'package:dart_server/dao/client_dao.dart';
import 'package:dart_server/dao/product_dao.dart';
import 'package:dart_server/services/client_service.dart';
import 'package:dart_server/services/product_service.dart';
import 'package:dart_server/apis/client_api.dart';
import 'package:dart_server/apis/product_api.dart';

class Injector {
  static late final MySqlDBConfiguration _db;
  static late final ClientDAO _clientDao;
  static late final ProductDAO _productDao;

  static late final ClientService _clientService;
  static late final ProductService _productService;

  static late final ClientApi _clientApi;
  static late final ProductApi _productApi;

  static void initialize() {
    _db = MySqlDBConfiguration();

    _clientDao = ClientDAO(_db);
    _productDao = ProductDAO(_db);

    _clientService = ClientService(_clientDao);
    _productService = ProductService(_productDao);

    _clientApi = ClientApi(_clientService);
    _productApi = ProductApi(_productService);
  }

  static ClientApi getClientApi() => _clientApi;
  static ProductApi getProductApi() => _productApi;
}
