
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pais_model.dart';

class ApiService {

  static const String _urlBase = 'https://restcountries.com/v3.1';


  Future<List<Pais>> buscarPaises() async {
    const String campos = 'name,flags,region,capital,population';

    final Uri url = Uri.parse('$_urlBase/all?fields=$campos');

    try {
      final resposta = await http.get(url);

      if (resposta.statusCode == 200) {
        final List<dynamic> dados = json.decode(resposta.body);

        List<Pais> paises = dados
            .map((itemJson) => Pais.doJson(itemJson))
            .toList();

        return paises;
      } else {
        throw Exception('Falha ao carregar países. Código: ${resposta.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro na requisição: $e');
    }
  }
}