import 'time_model.dart';

class JogoModel {
  final String grupo;
  final TimeModel time1;
  final TimeModel time2;
  int? gols1;
  int? gols2;
  TimeModel? vencedor;
  String status;

  JogoModel({
    required this.grupo,
    required this.time1,
    required this.time2,
    this.gols1,
    this.gols2,
    this.vencedor,
    this.status = 'pendente',
  });

  bool get isFinalizado => status == 'finalizado';

  String get placar {
    if (isFinalizado && gols1 != null && gols2 != null) {
      return '${gols1!} x ${gols2!}';
    }
    return 'Clique';
  }

  void definirPlacar(int g1, int g2) {
    gols1 = g1;
    gols2 = g2;
    status = 'finalizado';

    if (g1 > g2) {
      vencedor = time1;
    } else if (g2 > g1) {
      vencedor = time2;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'grupo': grupo,
      'time1': time1.toMap(),
      'time2': time2.toMap(),
      'gols1': gols1,
      'gols2': gols2,
      'status': status,
    };
  }
}
