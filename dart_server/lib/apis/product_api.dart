import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:dart_server/models/product.dart';
import 'package:dart_server/services/product_service.dart';

import 'standard_api.dart';

class ProductApi extends StandardApi {
  final ProductService service;

  ProductApi(this.service);

  @override
  Router get router {
    final r = Router();

    r.get('/', _findAll);
    r.get('/<id>', _findById);
    r.post('/', _create);
    r.put('/<id>', _update);
    r.delete('/<id>', _delete);

    return r;
  }

  Future<Response> _findAll(Request req) async {
    final list = await service.findAll();
    return Response.ok(jsonEncode(list.map((p) => p.toMap()).toList()));
  }

  Future<Response> _findById(Request req, String id) async {
    final item = await service.findById(int.parse(id));
    return Response.ok(jsonEncode(item?.toMap()));
  }

  Future<Response> _create(Request req) async {
    final data = jsonDecode(await req.readAsString());
    final p = Product.fromMap(data);
    await service.create(p);
    return Response.ok(jsonEncode({"message": "ok"}));
  }

  Future<Response> _update(Request req, String id) async {
    final data = jsonDecode(await req.readAsString());
    final p = Product.fromMap(data).copyWith(id: int.parse(id));
    await service.update(p);
    return Response.ok(jsonEncode({"message": "ok"}));
  }

  Future<Response> _delete(Request req, String id) async {
    await service.delete(int.parse(id));
    return Response.ok(jsonEncode({"message": "ok"}));
  }
}
