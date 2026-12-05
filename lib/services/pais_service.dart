
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/pais.dart';

class PaisService {
  final String apiKey = 'rc_live_c399889bd8b74aab9791f74655817d26';

  final String url =
      'https://api.restcountries.com/countries/v5?limit=25';

  Future<List<Pais>> listarPaises() async {
    try {
      final respuesta = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Accept': 'application/json',
        },
      );

      print('ESTADO: ${respuesta.statusCode}');

      if (respuesta.statusCode == 200) {
        final json = jsonDecode(respuesta.body);

        final List datos = json['data']['objects'];

        return datos.map((item) {
          return Pais.fromJson(
            Map<String, dynamic>.from(item),
          );
        }).toList();
      }

      throw Exception(
        'Error ${respuesta.statusCode}: ${respuesta.body}',
      );
    } catch (e) {
      print('ERROR AL CONSULTAR PAÍSES: $e');
      rethrow;
    }
  }
}
