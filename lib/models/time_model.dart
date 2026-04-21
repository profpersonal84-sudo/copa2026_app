class TimeModel {
  final String pais;
  final String bandeira;
  int pontos;
  int golsPro;
  int golsContra;
  int vitorias;
  int empates;
  int derrotas;

  TimeModel({
    required this.pais,
    required this.bandeira,
    this.pontos = 0,
    this.golsPro = 0,
    this.golsContra = 0,
    this.vitorias = 0,
    this.empates = 0,
    this.derrotas = 0,
  });

  int get saldoGols => golsPro - golsContra;
  int get jogosRealizados => vitorias + empates + derrotas;

  Map<String, dynamic> toMap() {
    return {
      'pais': pais,
      'bandeira': bandeira,
      'pontos': pontos,
      'golsPro': golsPro,
      'golsContra': golsContra,
      'vitorias': vitorias,
      'empates': empates,
      'derrotas': derrotas,
    };
  }

  factory TimeModel.fromMap(Map<String, dynamic> map) {
    return TimeModel(
      pais: map['pais'],
      bandeira: map['bandeira'],
      pontos: map['pontos'] ?? 0,
      golsPro: map['golsPro'] ?? 0,
      golsContra: map['golsContra'] ?? 0,
      vitorias: map['vitorias'] ?? 0,
      empates: map['empates'] ?? 0,
      derrotas: map['derrotas'] ?? 0,
    );
  }

  TimeModel copy() {
    return TimeModel(
      pais: pais,
      bandeira: bandeira,
      pontos: pontos,
      golsPro: golsPro,
      golsContra: golsContra,
      vitorias: vitorias,
      empates: empates,
      derrotas: derrotas,
    );
  }
}
