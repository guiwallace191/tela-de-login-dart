import 'package:flutter/material.dart';
import 'cadastro.dart';
import 'recuperarsenha.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.black,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/senai.png', width: 200), 
                  const Text("Login", style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(child: Text("Faça Login para Acessar o Sistema!", style: TextStyle(fontWeight: FontWeight.bold))),
                  const SizedBox(height: 20),
                  const Text("Email:"),
                  TextField(decoration: InputDecoration(hintText: "Insira seu email:", filled: true, fillColor: Colors.grey[100])),
                  const SizedBox(height: 15),
                  const Text("Senha:"),
                  TextField(obscureText: true, decoration: InputDecoration(hintText: "Insira sua senha:", filled: true, fillColor: Colors.grey[100])),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                      child: const Text("Entrar", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const CadastroPage())), child: const Text("Cadastre-se")),
                      TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const RecuperarSenhaPage())), child: const Text("Esqueceu a senha?")),
                    ],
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