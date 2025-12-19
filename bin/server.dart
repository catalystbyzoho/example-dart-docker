import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf_static/shelf_static.dart';

void main() async {
  final router = Router();

  // API Routes
  router.get('/api/time', _timeHandler);
  router.get('/api/random', _randomHandler);
  router.post('/api/echo', _echoHandler);

  // Static file handler for serving the HTML page
  final staticHandler = createStaticHandler(
    'public',
    defaultDocument: 'index.html',
  );

  // Combine routes
  final handler = Cascade()
      .add(router)
      .add(staticHandler)
      .handler;

  // Add CORS and logging middleware
  final pipeline = Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(_corsMiddleware())
      .addHandler(handler);

  // Start the server on port 9000
  final server = await shelf_io.serve(pipeline, InternetAddress.anyIPv4, 9000);
  print('Server running on http://${server.address.host}:${server.port}');
}

// Middleware to add CORS headers
Middleware _corsMiddleware() {
  return (Handler handler) {
    return (Request request) async {
      if (request.method == 'OPTIONS') {
        return Response.ok('', headers: _corsHeaders);
      }

      final response = await handler(request);
      return response.change(headers: _corsHeaders);
    };
  };
}

final _corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
  'Access-Control-Allow-Headers': 'Origin, Content-Type, Accept',
};

// Handler for /api/time - Returns current server time
Response _timeHandler(Request request) {
  final now = DateTime.now();
  final data = {
    'timestamp': now.toIso8601String(),
    'unix': now.millisecondsSinceEpoch,
    'formatted': now.toString(),
    'timezone': now.timeZoneName,
  };

  return Response.ok(
    jsonEncode(data),
    headers: {'Content-Type': 'application/json'},
  );
}

// Handler for /api/random - Returns a random number
Response _randomHandler(Request request) {
  final random = Random();
  final data = {
    'number': random.nextInt(1000),
    'decimal': random.nextDouble(),
    'boolean': random.nextBool(),
  };

  return Response.ok(
    jsonEncode(data),
    headers: {'Content-Type': 'application/json'},
  );
}

// Handler for /api/echo - Echoes back the request body
Future<Response> _echoHandler(Request request) async {
  try {
    final body = await request.readAsString();
    
    // Try to parse as JSON, if it fails, just echo the string
    dynamic parsedBody;
    try {
      parsedBody = jsonDecode(body);
    } catch (e) {
      parsedBody = body;
    }

    final data = {
      'echo': parsedBody,
      'contentType': request.headers['content-type'] ?? 'unknown',
      'method': request.method,
      'receivedAt': DateTime.now().toIso8601String(),
    };

    return Response.ok(
      jsonEncode(data),
      headers: {'Content-Type': 'application/json'},
    );
  } catch (e) {
    return Response.internalServerError(
      body: jsonEncode({'error': 'Failed to process request: $e'}),
      headers: {'Content-Type': 'application/json'},
    );
  }
}
