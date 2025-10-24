import 'package:flutter/material.dart';
import '../models/pais_model.dart';
import '../screens/detalhes_pais_screen.dart';

class PaisCard extends StatelessWidget {
  final Pais pais;

  const PaisCard({super.key, required this.pais});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (contexto) => DetalhesPaisScreen(pais: pais),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    pais.urlBandeira,
                    width: 80,
                    height: 50,
                    fit: BoxFit.cover,
                    loadingBuilder: (contexto, widgetFilho, progresso) {
                      if (progresso == null) return widgetFilho;
                      return const SizedBox(
                        width: 80,
                        height: 50,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (contexto, erro, stackTrace) {
                      return Container(
                        width: 80,
                        height: 50,
                        color: Colors.grey[200],
                        child:
                        const Icon(Icons.error_outline, color: Colors.red),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 16.0),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pais.nome,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        pais.regiao,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
