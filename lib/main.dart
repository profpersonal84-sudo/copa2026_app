import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/tabela_jogos_screen.dart';
import 'screens/fase_final_screen.dart';
import 'data/dados_copa.dart';
import 'models/grupo_model.dart';
import 'models/jogo_model.dart';
import 'services/calculadora_service.dart';
import 'services/database_service.dart';
import 'models/usuario_model.dart';

void main() {
  runApp(const Copa2026App());
}

class Copa2026App extends StatelessWidget {
  const Copa2026App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Copa do Mundo 2026 - Simulador Oficial',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          primary: Colors.green,
          secondary: Colors.amber,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final DatabaseService _databaseService = DatabaseService();

  // Estado compartilhado entre as telas
  late List<GrupoModel> grupos;
  late CalculadoraService _calculadora;

  UsuarioModel? _usuarioLogado;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _calculadora = CalculadoraService();
    _carregarUsuarioLogado();
    _inicializarGrupos();
  }

  Future<void> _carregarUsuarioLogado() async {
    final usuario = await _databaseService.getUsuarioLogado();
    setState(() {
      _usuarioLogado = usuario;
    });
  }

  void _inicializarGrupos() {
    grupos = [];
    DadosCopa.grupos.forEach((nomeGrupo, times) {
      var grupo = GrupoModel(
        nome: nomeGrupo,
        times: times.map((t) => t.copy()).toList(),
      );

      for (int i = 0; i < times.length; i++) {
        for (int j = i + 1; j < times.length; j++) {
          grupo.jogos.add(
            JogoModel(
              grupo: nomeGrupo,
              time1: grupo.times[i],
              time2: grupo.times[j],
            ),
          );
        }
      }

      grupos.add(grupo);
    });

    _calculadora.recalcularTodosGrupos(grupos);
  }

  void _atualizarPontuacao() {
    _calculadora.recalcularTodosGrupos(grupos);
    setState(() {});
  }

  void _resetarTudo() {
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
    _calculadora.recalcularTodosGrupos(grupos);
    setState(() {});
  }

  Future<void> _fazerLogout() async {
    if (_usuarioLogado != null) {
      await _databaseService.logout(_usuarioLogado!.id!);
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/login');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Logout realizado com sucesso!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Copa do Mundo 2026 - Simulador Oficial'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                DadosCopa.mexicoGreen,
                DadosCopa.usaBlue,
                DadosCopa.canadaRed,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.emoji_events), text: 'Fase de Grupos'),
            Tab(icon: Icon(Icons.flag), text: 'Fase Final'),
          ],
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
        ),
        actions: [
          // Ícone de perfil com menu de logout
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle),
            onSelected: (value) {
              if (value == 'logout') {
                _fazerLogout();
              }
            },
            itemBuilder: (context) => [
              if (_usuarioLogado != null)
                PopupMenuItem(
                  enabled: false,
                  child: Text(
                    'Olá, ${_usuarioLogado!.nome}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Sair'),
                  ],
                ),
              ),
            ],
          ),
          // Botão de reset
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _resetarTudo();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Todos os resultados foram resetados!'),
                ),
              );
            },
            tooltip: 'Resetar todos os resultados',
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          TabelaJogosScreen(
            grupos: grupos,
            onPontuacaoAtualizada: _atualizarPontuacao,
          ),
          FaseFinalScreen(
            grupos: grupos,
            onResetarFase: () {
              setState(() {});
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarRegulamento(context),
        icon: const Icon(Icons.description),
        label: const Text('Regulamento'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
    );
  }

  void _mostrarRegulamento(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Regulamento FIFA 2026'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                '📋 Critérios de Desempate (Art. 13):',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text('1️⃣ Maior número de pontos no confronto direto'),
              Text('2️⃣ Melhor saldo de gols no confronto direto'),
              Text('3️⃣ Maior número de gols marcados no confronto direto'),
              Text('4️⃣ Melhor saldo de gols geral'),
              Text('5️⃣ Maior número de gols marcados geral'),
              SizedBox(height: 10),
              Text(
                '🏆 Melhores Terceiros:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Os 8 melhores terceiros colocados avançam'),
              SizedBox(height: 10),
              Text('⚽ Formato:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('48 seleções | 12 grupos | Oitavas com 32 times'),
              SizedBox(height: 10),
              Text(
                '🎮 Como usar - FASE POR FASE:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '1️⃣ Defina os resultados da fase de grupos (clique nos jogos)',
              ),
              Text('2️⃣ Clique em "INICIAR FASE ELIMINATÓRIA"'),
              Text('3️⃣ Veja os classificados e o chaveamento'),
              Text('4️⃣ Simule as OITAVAS → QUARTAS → SEMI → FINAL'),
              Text('5️⃣ Cada fase é simulada separadamente!'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendi'),
          ),
        ],
      ),
    );
  }
}
