import 'package:flutter/material.dart';
void main() {
  runApp(const MeuApp());
}
class MeuApp extends StatelessWidget {
  const MeuApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catálogo Harry Potter',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const TelaPrincipal(),
    );
  }
}
class Filme {
  final String nome;
  final String capa;
  final String sinopse;
  Filme({
    required this.nome,
    required this.capa,
    required this.sinopse,
  });
}
class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});
  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}
class _TelaPrincipalState extends State<TelaPrincipal> {
  final TextEditingController controller = TextEditingController();
  Color corFundo = Colors.white;
  List<Filme> filmes = [
    Filme(
      nome: "Harry Potter e a Pedra Filosofal (2001)",
      capa: "assets/pedra.jpg",
      sinopse:
          "Harry Potter descobre, aos 11 anos, que é um bruxo famoso e vai para a Escola de Magia e Bruxaria de Hogwarts. Ele faz amigos, Rony e Hermione, e descobre um segredo escondido na escola.",
    ),
    Filme(
      nome: "Harry Potter e a Câmara Secreta (2002)",
      capa: "assets/camara.jpg",
      sinopse:
          "Harry retorna para o segundo ano e ignora avisos de perigo. Estranhos ataques deixam alunos petrificados, e Harry descobre ser um ofidioglota, enfrentando o herdeiro de Salazar Slytherin.",
    ),
    Filme(
      nome: "Harry Potter e o Prisioneiro de Azkaban (2004)",
      capa: "assets/azkaban.jpg",
      sinopse:
          "O perigoso assassino Sirius Black foge da prisão de Azkaban e parece estar atrás de Harry. O filme introduz dementadores e revela a verdade sobre o passado dos pais de Harry.",
    ),
    Filme(
      nome: "Harry Potter e o Cálice de Fogo (2005)",
      capa: "assets/calice.jpg",
      sinopse:
          "Harry é misteriosamente selecionado para o perigoso Torneio Tribruxo. O torneio revela o retorno do vilão Lord Voldemort.",
    ),

    Filme(
      nome: "Harry Potter e a Ordem da Fênix (2007)",
      capa: "assets/fenix.jpg",
      sinopse:
          "Harry treina secretamente seus amigos em defesa contra as trevas, enquanto o Ministério da Magia nega o retorno de Voldemort e uma professora autoritária assume Hogwarts.",
    ),
    Filme(
      nome: "Harry Potter e o Enigma do Príncipe (2009)",
      capa: "assets/enigma.jpg",
      sinopse:
          "Harry encontra um livro de poções antigo e começa a aprender sobre o passado de Voldemort para encontrar seus pontos fracos, enquanto Dumbledore prepara o garoto para a batalha final.",
    ),
    Filme(
      nome: "Harry Potter e as Relíquias da Morte - Parte 1 (2010)",
      capa: "assets/reliquias1.jpg",
      sinopse:
          "Harry, Rony e Hermione deixam Hogwarts para destruir as Horcruxes, objetos que guardam a alma de Voldemort. Eles vivem fugindo e enfrentando perigos sozinhos.",
    ),
    Filme(
      nome: "Harry Potter e as Relíquias da Morte - Parte 2 (2011)",
      capa: "assets/reliquias2.jpg",
      sinopse:
          "A batalha final acontece em Hogwarts. Harry enfrenta Voldemort para salvar o mundo bruxo, resultando na morte do vilão e no fim da guerra.",
    ),
  ];

  void alterarCor() {
    setState(() {
      corFundo =
          corFundo == Colors.white ? Colors.deepPurple.shade100 : Colors.white;
    });
  }

  void adicionarFilme() {
    if (controller.text.isNotEmpty) {
      setState(() {
        filmes.add(
          Filme(
            nome: controller.text,
            capa: "assets/pedra.jpg",
            sinopse: "Sinopse não disponível.",
          ),
        );

        controller.clear();
      });
    }
  }

  void removerFilme(int index) {
    setState(() {
      filmes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundo,

      appBar: AppBar(
        title: const Text("Catálogo Harry Potter"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: controller,

              decoration: const InputDecoration(
                labelText: "Digite um filme",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: adicionarFilme,
                    child: const Text("Adicionar"),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(
                    onPressed: alterarCor,
                    child: const Text("Alterar Cor"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: filmes.length,

                itemBuilder: (context, index) {
                  return Card(
                    elevation: 5,
                    margin: const EdgeInsets.only(bottom: 12),

                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10),

                      leading: Image.asset(
                        filmes[index].capa,
                        width: 60,
                        fit: BoxFit.contain,
                      ),

                      title: Text(
                        filmes[index].nome,

                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),

                      subtitle: Text(
                        filmes[index].sinopse,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (context) =>
                                TelaDetalhes(filme: filmes[index]),
                          ),
                        );
                      },

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),

                        onPressed: () => removerFilme(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaDetalhes extends StatelessWidget {
  final Filme filme;

  const TelaDetalhes({
    super.key,
    required this.filme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(filme.nome),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              Image.asset(
                filme.capa,
                height: 300,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 20),

              Text(
                filme.nome,

                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),

                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Text(
                filme.sinopse,

                style: const TextStyle(
                  fontSize: 18,
                  height: 1.5,
                ),

                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}