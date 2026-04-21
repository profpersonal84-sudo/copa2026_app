import 'time_model.dart';
import 'jogo_model.dart';

class GrupoModel {
  final String nome;
  final List<TimeModel> times;
  List<JogoModel> jogos;

  GrupoModel({required this.nome, required this.times, List<JogoModel>? jogos})
    : jogos = jogos ?? [];

  List<TimeModel> get timesOrdenados {
    var ordenados = List<TimeModel>.from(times);
    ordenados.sort((a, b) {
      if (a.pontos != b.pontos) return b.pontos.compareTo(a.pontos);
      int saldoA = a.saldoGols;
      int saldoB = b.saldoGols;
      if (saldoA != saldoB) return saldoB.compareTo(saldoA);
      if (a.golsPro != b.golsPro) return b.golsPro.compareTo(a.golsPro);

      for (var jogo in jogosDoGrupo) {
        if ((jogo.time1.pais == a.pais && jogo.time2.pais == b.pais) ||
            (jogo.time1.pais == b.pais && jogo.time2.pais == a.pais)) {
          if (jogo.isFinalizado && jogo.gols1 != null && jogo.gols2 != null) {
            bool aEhTime1 = jogo.time1.pais == a.pais;
            int golsA = aEhTime1 ? jogo.gols1! : jogo.gols2!;
            int golsB = aEhTime1 ? jogo.gols2! : jogo.gols1!;
            if (golsA != golsB) return golsB.compareTo(golsA);
          }
          break;
        }
      }
      return 0;
    });
    return ordenados;
  }

  List<JogoModel> get jogosDoGrupo {
    return jogos.where((j) => j.grupo == nome).toList();
  }
}
