import 'package:dart_server/dao/product_dao.dart';
import 'package:dart_server/models/product.dart';

class ProductService {
  final ProductDAO dao;

  ProductService(this.dao);

  Future<List<Product>> findAll() => dao.findAll();
  Future<Product?> findById(int id) => dao.findById(id);
  Future<bool> create(Product p) => dao.create(p);
  Future<bool> update(Product p) => dao.update(p);
  Future<bool> delete(int id) => dao.delete(id);
}
