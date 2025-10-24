class Pais {
  final String nome;
  final String urlBandeira;
  final String urlBandeiraSvg;
  final String regiao;
  final String capital;
  final int populacao;

  Pais({
    required this.nome,
    required this.urlBandeira,
    required this.urlBandeiraSvg,
    required this.regiao,
    required this.capital,
    required this.populacao,
  });


  factory Pais.doJson(Map<String, dynamic> json) {
    return Pais(
      nome: json['name']['common'] ?? 'N/D',
      urlBandeira: json['flags']['png'] ?? '',
      urlBandeiraSvg: json['flags']['svg'] ?? '',
      regiao: json['region'] ?? 'N/D',
      capital: (json['capital'] != null && json['capital'].isNotEmpty)
          ? json['capital'][0]
          : 'N/D',
      populacao: json['population'] ?? 0,
    );
  }
}
