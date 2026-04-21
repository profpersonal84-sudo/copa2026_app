import '../models/jogo_model.dart';
import '../models/grupo_model.dart';

class CalculadoraService {
  void calcularPontuacaoGrupo(GrupoModel grupo) {
    // Resetar estatísticas
    for (var time in grupo.times) {
      time.pontos = 0;
      time.golsPro = 0;
      time.golsContra = 0;
      time.vitorias = 0;
      time.empates = 0;
      time.derrotas = 0;
    }

    // Calcular baseado nos jogos
    for (var jogo in grupo.jogosDoGrupo) {
      _processarJogo(jogo);
    }
  }

  void _processarJogo(JogoModel jogo) {
    if (!jogo.isFinalizado) return;

    final gols1 = jogo.gols1;
    final gols2 = jogo.gols2;

    if (gols1 == null || gols2 == null) return;

    final time1 = jogo.time1;
    final time2 = jogo.time2;

    time1.golsPro += gols1;
    time1.golsContra += gols2;
    time2.golsPro += gols2;
    time2.golsContra += gols1;

    if (gols1 > gols2) {
      time1.pontos += 3;
      time1.vitorias++;
      time2.derrotas++;
    } else if (gols2 > gols1) {
      time2.pontos += 3;
      time2.vitorias++;
      time1.derrotas++;
    } else {
      time1.pontos += 1;
      time2.pontos += 1;
      time1.empates++;
      time2.empates++;
    }
  }

  void recalcularTodosGrupos(List<GrupoModel> grupos) {
    for (var grupo in grupos) {
      calcularPontuacaoGrupo(grupo);
    }
  }

  void resetarEstatisticas(List<GrupoModel> grupos) {
    for (var grupo in grupos) {
      for (var time in grupo.times) {
        time.pontos = 0;
        time.golsPro = 0;
        time.golsContra = 0;
        time.vitorias = 0;
        time.empates = 0;
        time.derrotas = 0;
      }
      for (var jogo in grupo.jogos) {
        jogo.gols1 = null;
        jogo.gols2 = null;
        jogo.vencedor = null;
        jogo.status = 'pendente';
      }
    }
  }
}
