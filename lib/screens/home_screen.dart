

import 'package:flutter/material.dart';
import '../models/pais_model.dart';
import '../services/api_service.dart';
import '../widgets/pais_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  final ApiService _apiServico = ApiService();
  late Future<List<Pais>> _futurePaises;

  @override
  void initState() {
    super.initState();
    _futurePaises = _apiServico.buscarPaises();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Países do Mundo'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Pais>>(
        future: _futurePaises,
        builder: (contexto, resultado) {

          if (resultado.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (resultado.hasError) {
            return Center(
              child: Text(
                'Ocorreu um erro: ${resultado.error}',
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          if (resultado.hasData) {
            final List<Pais> paises = resultado.data!;

            if (paises.isEmpty) {
              return const Center(child: Text('Nenhum país foi encontrado.'));
            }

            return ListView.builder(
              itemCount: paises.length,
              itemBuilder: (contexto, index) {
                final pais = paises[index];
                // Usa o PaisCard
                return PaisCard(pais: pais);
              },
            );
          }

          return const Center(child: Text('Iniciando...'));
        },
      ),
    );
  }
}