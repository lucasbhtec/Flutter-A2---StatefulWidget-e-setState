import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  // O DevicePreview ajuda a testar o layout em diferentes tamanhos de tela (responsividade)
  runApp(DevicePreview(
    builder: (context) => MeuApp(),
  ));
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, // Remove a faixa de "debug" do canto da tela
      theme: ThemeData(
        useMaterial3: true, // Ativa o design system mais moderno do Google
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          secondary:
              Colors.redAccent, // Definindo uma cor secundária para usar no app
        ),
      ),
      home: TeladDesign(),
    );
  }
}

class TeladDesign extends StatefulWidget {
  const TeladDesign({super.key});

  // ATENÇÃO: Como este widget é StatelessWidget, mudar essa variável
  // não fará a tela atualizar visualmente (re-renderizar).

  State<TeladDesign> createState() => TeladDesignState();

}



class TeladDesignState extends State<TeladDesign> {

  String url = 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/22/Lamborghini_Egoista_right_mod.jpg/250px-Lamborghini_Egoista_right_mod.jpg';


  @override
  Widget build(BuildContext context) {
    // Buscando as cores do tema definido lá no MaterialApp (Boa prática!)
    final cores = Theme.of(context).colorScheme;


    void realizarMudanca() {
        String novaFotoURL = 'https://i5.walmartimages.com/seo/Iconic-Arts-Laminated-36x24-Poster-Lamborghini-Egoista_791fe6ef-d2a2-422a-8075-83df2f21c38b.09d0562c23b8095a6f41fc9b1f7154c1.jpeg';
        
      setState(() {
             url = novaFotoURL;
      });


    }

    return Scaffold(
        // Scaffold fornece a estrutura básica (Barra superior, corpo, etc)
        appBar: AppBar(
          title: const Text(
            'Lucas C.',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 10,
            ),
          ),
          backgroundColor: cores.secondary, // Usando a cor secundária do tema
          centerTitle: true,
        ),
        body: Container( 
          padding: EdgeInsets.all(20),
          child: Card(
          child: Column(
            
            children: [
              Image.network(
                  url,
                  height: 150,
                  width: 250,
                  fit: BoxFit
                      .contain, // Faz a imagem preencher o espaço sem distorcer
                ),
              const Text('Lamborghini Egoista',style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,),),
              const Text('''
                é um protótipo hiper-exclusivo e de exemplar único, criado em 2013 para celebrar o 50º aniversário da marca italiana.
              '''),
              ElevatedButton(onPressed: realizarMudanca, child: Text("Clique em mim")),

              // Image.network carrega imagens da internet

              // Chamando o widget de botão várias vezes com textos diferentes

              const SizedBox(height: 50), // Espaçamento vazio no final
            ],
          ),
        )
        ));
  }
}
