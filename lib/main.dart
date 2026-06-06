import 'package:flutter/material.dart';

void main() {
  runApp(const MeuAplicativo());
}

// ---------------------------------------------------------
// PASSO 3: O CÓDIGO MÃE (Configurações Gerais do App)
// ---------------------------------------------------------
class MeuAplicativo extends StatelessWidget {
  const MeuAplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // Remove aquela faixinha vermelha de "Debug" do canto da tela
      debugShowCheckedModeBanner: false, 
      home: TelaContador(),
    );
  }
}

// ---------------------------------------------------------
// PASSO 4: A TELA DINÂMICA (Fachada do StatefulWidget)
// ---------------------------------------------------------
class TelaContador extends StatefulWidget {
  const TelaContador({super.key});

  @override
  State<TelaContador> createState() => _TelaContadorState();
}

// ---------------------------------------------------------
// OS BASTIDORES: Onde a mágica e o Ciclo de Vida acontecem
// ---------------------------------------------------------
class _TelaContadorState extends State<TelaContador> {
  // Variável que guarda o estado (o dado que muda na tela)
  int _contador = 0;

  // CICLO DE VIDA: Executa uma única vez quando a tela abre
  @override
  void initState() {
    super.initState();
    debugPrint('A tela nasceu! O contador começou em: $_contador');
  }

  // CICLO DE VIDA: Executa quando a tela é destruída/fechada
  @override
  void dispose() {
    debugPrint('A tela foi fechada e a memória foi limpa!');
    super.dispose();
  }

  // CICLO DE VIDA: O construtor visual (Roda no início e a cada setState)
  @override
  Widget build(BuildContext context) {
    debugPrint('A função build() rodou! Desenhando a tela...');

    return Scaffold(
      // 1. FUNDO DA TELA: Verde bem clarinho (Tom pastel)
      backgroundColor: Colors.green[50], 
      
      appBar: AppBar(
        title: const Text('Meu Primeiro App'),
        // Deixando a barra do topo em um verde médio para combinar
        backgroundColor: Colors.green[600],
        foregroundColor: Colors.white, // Deixa o texto do topo branco
      ),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Você clicou no botão tantas vezes:',
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
            const SizedBox(height: 10), // Um widget invisível só para dar espaço
            Text(
              '$_contador',
              style: const TextStyle(
                fontSize: 60, 
                fontWeight: FontWeight.bold,
                color: Colors.green, // Número em verde também
              ),
            ),
          ],
        ),
      ),
      
      // 2. BOTÃO FLUTUANTE: Verde escuro
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[800], 
        onPressed: () {
          // O GATILHO: Modifica o dado e avisa ao Flutter para rodar o build() de novo
          setState(() {
            _contador++;
          });
        },
        // 3. ÍCONE: Sinal de + em branco
        child: const Icon(
          Icons.add,
          color: Colors.white, 
        ),
      ),
    );
  }
}