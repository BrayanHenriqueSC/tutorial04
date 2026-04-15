import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

enum PeriodoEstudo { manha, tarde, noite, madrugada}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() =>_MainAppState();
}

class _MainAppState extends State<MainApp> {

  PeriodoEstudo? _melhorPeriodo = PeriodoEstudo.manha;


  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        
        appBar: AppBar(title: Text("Quizz"), backgroundColor: Colors.green),

        body: SingleChildScrollView(
          padding: EdgeInsets.all(20.0),

          child: Column(
            children: [
              Text("Na sua opiniao, qual o melhor horario de estudo ?"),

              RadioGroup<PeriodoEstudo> (
                groupValue: _melhorPeriodo,

                onChanged: (PeriodoEstudo? value){
                  setState((){
                    _melhorPeriodo = value;
                    print("Periodo escolhido: ${_melhorPeriodo}");
                  });
                },


                
              )
            ],
          
          
          )
        ),
      ),
    );
  }

}