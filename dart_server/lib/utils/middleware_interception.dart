import 'package:shelf/shelf.dart';

class MiddlewareInterception {
  // middleware que retorna um Handler (tipo correto)
  static Middleware get logRequests {
    return (Handler innerHandler) {
      return (Request request) async {
        final start = DateTime.now();
        final response = await innerHandler(request);
        final end = DateTime.now();
        final elapsed = end.difference(start).inMilliseconds;
        print('[${end.toIso8601String()}] ${request.method} ${request.requestedUri} -> ${response.statusCode} (${elapsed}ms)');
        return response;
      };
    };
  }
}
