import 'package:dart_server/dao/client_dao.dart';
import 'package:dart_server/models/client.dart';

class ClientService {
  final ClientDAO dao;

  ClientService(this.dao);

  Future<List<Client>> findAll() => dao.findAll();
  Future<Client?> findById(int id) => dao.findById(id);
  Future<bool> create(Client c) => dao.create(c);
  Future<bool> update(Client c) => dao.update(c);
  Future<bool> delete(int id) => dao.delete(id);
}
