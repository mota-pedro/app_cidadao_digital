import 'package:flutter/material.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surface,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: MediaQuery.sizeOf(context).height * 0.25,
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: theme.primary,
              ),
              child: Image.asset("lib/images/logo.png")
            ),
            Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sobre Nós",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                      "O acesso a serviços públicos no Brasil ainda é um desafio para grande parte da população. Burocracia, informações desencontradas e dificuldades no uso de ferramentas digitais acabam dificultando tarefas simples, como solicitar documentos, realizar agendamentos ou consultar benefícios. Mesmo com os avanços da digitalização, muitos cidadãos ainda encontram barreiras que tornam esses processos demorados e pouco acessíveis."
                  ),
                  SizedBox(height: 16),
                  Text(
                      "Pensando nisso, nasceu a Plataforma Cidadão Digital: uma solução desenvolvida para centralizar e simplificar o acesso a diversos serviços públicos, reunindo em um só lugar orientações claras, links diretos, tutoriais visuais e linguagem acessível. Nosso objetivo é facilitar a vida do cidadão, reduzir a burocracia e promover inclusão digital, garantindo que mais pessoas possam exercer seus direitos com autonomia e praticidade."
                  ),
                  SizedBox(height: 16),
                  Text(
                      "A plataforma foi projetada para ser intuitiva, responsiva e fácil de usar, atendendo diferentes perfis de usuários — inclusive aqueles com pouca familiaridade com tecnologia. Além disso, buscamos oferecer suporte e materiais educativos que ajudem o cidadão a compreender cada etapa dos serviços disponíveis."
                  ),
                  SizedBox(height: 16),
                  Text(
                      "Trabalhamos continuamente para mapear os principais serviços públicos utilizados pela população e aprimorar a experiência dentro do aplicativo. Acreditamos que a tecnologia pode ser uma grande aliada na promoção da cidadania, aproximando o cidadão dos serviços que ele precisa, de forma simples, rápida e acessível."
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Cidadão Digital — facilitando o acesso aos seus direitos.",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
