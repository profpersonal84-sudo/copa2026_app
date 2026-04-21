import 'dart:math';
import '../models/jogo_model.dart';
import '../models/time_model.dart';
import '../models/grupo_model.dart';

class SimuladorService {
  final Random _random = Random();

  int gerarGolsAleatorios() {
    int valor = _random.nextInt(100);
    if (valor < 25) return 0;
    if (valor < 50) return 1;
    if (valor < 70) return 2;
    if (valor < 85) return 3;
    return 4;
  }

  void simularJogo(JogoModel jogo) {
    int gols1 = gerarGolsAleatorios();
    int gols2 = gerarGolsAleatorios();
    jogo.definirPlacar(gols1, gols2);
  }

  TimeModel simularPartidaEliminatoria(TimeModel time1, TimeModel time2) {
    int gols1 = gerarGolsAleatorios();
    int gols2 = gerarGolsAleatorios();

    if (gols1 == gols2) {
      return time1;
    }

    return gols1 > gols2 ? time1 : time2;
  }

  List<TimeModel> selecionarMelhoresTerceiros(List<GrupoModel> grupos) {
    List<TimeModel> terceiros = [];

    for (var grupo in grupos) {
      var ordenados = grupo.timesOrdenados;
      if (ordenados.length >= 3) {
        terceiros.add(ordenados[2]);
      }
    }

    terceiros.sort((a, b) {
      if (a.pontos != b.pontos) return b.pontos.compareTo(a.pontos);
      return b.saldoGols.compareTo(a.saldoGols);
    });

    return terceiros.take(8).toList();
  }
}
