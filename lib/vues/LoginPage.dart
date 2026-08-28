import 'package:flutter/material.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _login_pageState();
}

class _login_pageState extends State<LoginPage> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('connexion'),

      ),
      body:Padding(
        padding: const EdgeInsets.all(16,0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailcontroller,
              decoration: const InputDecoration(
                labelText: 'E-mail',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
                onPressed: (){
                  String password= passwordcontroller.text;
                  String email= emailcontroller.text;
                  print("E-mail entre:$email");
                  print("mot de passe entre:$password");

            }, child: const Text('SE CONNECTER'),
            )
          ],
        ),
      ) ,
    );
  }
}
