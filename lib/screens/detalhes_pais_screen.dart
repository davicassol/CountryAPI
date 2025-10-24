import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/pais_model.dart';
import 'package:intl/intl.dart';


class DetalhesPaisScreen extends StatelessWidget {
  final Pais pais;

  const DetalhesPaisScreen({super.key, required this.pais});

  @override
  Widget build(BuildContext context) {
    final formatadorNumero = NumberFormat.decimalPattern('pt_BR');

    return Scaffold(
      appBar: AppBar(
        title: Text(pais.nome),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: SvgPicture.network(
                  pais.urlBandeiraSvg,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  placeholderBuilder: (contexto) => Container(
                    width: double.infinity,
                    height: 200,
                    color: Colors.grey[200],
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ),
              ),

              const SizedBox(height: 24.0),

              Text(
                pais.nome,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16.0),
              const Divider(),
              const SizedBox(height: 16.0),

              _buildLinhaDetalhe(
                context,
                icon: Icons.location_city_rounded,
                titulo: 'Capital',
                valor: pais.capital,
              ),

              const SizedBox(height: 12.0),

              _buildLinhaDetalhe(
                context,
                icon: Icons.people_alt_rounded,
                titulo: 'População',
                valor: formatadorNumero.format(pais.populacao),
              ),

              const SizedBox(height: 12.0),

              _buildLinhaDetalhe(
                context,
                icon: Icons.public_rounded,
                titulo: 'Região',
                valor: pais.regiao,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLinhaDetalhe(BuildContext context,
      {required IconData icon, required String titulo, required String valor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
          size: 28.0,
        ),
        const SizedBox(width: 16.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              valor,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        )
      ],
    );
  }
}

