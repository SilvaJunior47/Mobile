import 'package:mysql1/mysql1.dart';

class MySqlDBConfiguration {
  Future<MySqlConnection> openConnection() {
    return MySqlConnection.connect(
      ConnectionSettings(
        host: 'localhost', // <<< IMPORTANTE
        port: 3307,
        user: 'root',
        password: '789456123',
        db: 'backend_mobile_ii',
      ),
    );
  }
}
