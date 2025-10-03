import 'dart:convert';
import 'package:http/http.dart' as http;
import 'http_client_provider.dart';
import '../error/exceptions.dart';

class BaseApiClient {
  final http.Client _client; 
  
  BaseApiClient() : _client = HttpClientProvider().client;

  Future<dynamic> get({
    required String baseUrl, 
    required String path,
    Map<String, dynamic>? params,
  }) async {
    final uri = Uri.parse('$baseUrl$path').replace(
      queryParameters: params?.map((key, value) => MapEntry(key, value.toString())),
    );

    try {
      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 20));

      return _handleResponse(response);
      
    } on Exception catch (e) {
      throw NetworkException('Error de conexión: ${e.toString()}');
    }
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body); 
    } 
    
    switch (response.statusCode) {
      case 400:
        throw BadRequestException('Solicitud inválida (400)');
      case 401:
        throw UnauthorizedException('No autorizado (401)');
      case 404:
        throw NotFoundException('Recurso no encontrado (404)');
      case 500:
        throw ServerException('Error interno del servidor (500)');
      default:
        throw UnknownException('Error desconocido: ${response.statusCode}');
    }
  }
}