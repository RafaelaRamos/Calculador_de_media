
import 'package:flutter/material.dart';


class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key, required this.title});


  final String title;

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}


class _CalculadoraPageState extends State<CalculadoraPage> {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final nota1Controller = TextEditingController();
  final nota2Controller = TextEditingController();
  final nota3Controller = TextEditingController();

  String nome = "";
  String email = "";
  String notas = "";
  String media = "";

  void _calcularMedia() {
    double n1 = double.tryParse(nota1Controller.text) ?? 0;
    double n2 = double.tryParse(nota2Controller.text) ?? 0;
    double n3 = double.tryParse(nota3Controller.text) ?? 0;
     double m = (n1 + n2 + n3) / 3;
    setState(() {
      nome = nomeController.text;
      email = emailController.text;
      notas = "$n1, $n2, $n3";
      media = m.toStringAsFixed(2);
    
    });
  }

  void _limparCampos() {

    nomeController.clear();
    emailController.clear();
    nota1Controller.clear();
    nota2Controller.clear();
    nota3Controller.clear();

    setState(() {
      nome = "";
      email = "";
      notas = "";
      media = "";

    });
  }
  @override
  void dispose() {

    nomeController.dispose();
    emailController.dispose();
    nota1Controller.dispose();
    nota2Controller.dispose();
    nota3Controller.dispose();

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title,style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
             children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                   "Calculador de média",style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)
                               ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: nomeController,
                        decoration:InputDecoration(
                          label:Text("Nome"), 
                          hintText: 'Digite o nome',
                          border: OutlineInputBorder(),
                          
                        )),
                ),
             
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: emailController,
                  decoration:InputDecoration(
                           label:Text("Email"), 
                           hintText: 'Digite o email',
                           border: OutlineInputBorder(),
                  )),
                ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Row(
                   children: [
                     Expanded(
                       child: TextField(
                        controller: nota1Controller,
                         decoration: InputDecoration(
                           labelText: "Nota 1",
                           hintText: "nota 1",
                           border: OutlineInputBorder(),
                         ),
                       ),
                     ),
                 
                     SizedBox(width: 10),
                 
                     Expanded(
                       child: TextField(
                        controller: nota2Controller,
                         decoration: InputDecoration(
                           labelText: "Nota 2",
                           hintText: "nota 2",
                           border: OutlineInputBorder(),
                         ),
                       ),
                     ),
                 
                     SizedBox(width: 10),
                 
                     Expanded(
                       child: TextField(
                        controller: nota3Controller,
                         decoration: InputDecoration(
                           labelText: "Nota 3",
                           hintText: "nota 3",
                           border: OutlineInputBorder(),
                         ),
                       ),
                     ),
                   ],
                 ),
               ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                     width: double.infinity,
                     height: 55,
                    child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: (){
                              _calcularMedia();
                            }, child: Text("Calcular média",style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.w900),)),
                  ),
                ),
                SizedBox(height: 15),
                Text("Resultados",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w900)),
               ResultadoWidget(titulo: "Nome: ", resultado: nome,),
               ResultadoWidget(titulo: "Email: ",resultado: email,),
               ResultadoWidget(titulo: "Notas: ",resultado: notas,),
               ResultadoWidget(titulo: "Média: ",resultado: media,),
             
                  Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                     width: double.infinity,
            height: 55,
                    child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: (){
                              _limparCampos();
                            }, child: Text("Apagar os campos",style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.w900),)),
                  ),
                ),
               
             ],
           ),
        ),
      ),
      
    );
  }
}

class ResultadoWidget extends StatelessWidget {
  final String  titulo;
  final String? resultado;

 const ResultadoWidget({
    super.key,
    required this.titulo,
    this.resultado
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(titulo,style: TextStyle(fontSize: 14)),
        Text(resultado ?? "",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w900))
      ],
    );
  }
}
