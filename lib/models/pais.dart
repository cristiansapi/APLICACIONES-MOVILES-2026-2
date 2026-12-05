
class Pais {
  final String nombre;
  final String capital;
  final String banderaUrl;
  final String banderaEmoji;
  final String codigo;
  final String region;
  final int poblacion;

  Pais({
    required this.nombre,
    required this.capital,
    required this.banderaUrl,
    required this.banderaEmoji,
    required this.codigo,
    required this.region,
    required this.poblacion,
  });

  factory Pais.fromJson(Map<String, dynamic> json) {
    final List capitales = json['capitals'] ?? [];

    return Pais(
      nombre: json['names']?['common'] ?? 'Sin nombre',
      capital: capitales.isNotEmpty
          ? capitales.first['name'] ?? 'Sin capital'
          : 'Sin capital',
      banderaUrl: json['flag']?['url_png'] ?? '',
      banderaEmoji: json['flag']?['emoji'] ?? '🏳️',
      codigo: json['codes']?['alpha_2'] ?? '',
      region: json['region'] ?? 'Sin región',
      poblacion: json['population'] ?? 0,
    );
  }
}
