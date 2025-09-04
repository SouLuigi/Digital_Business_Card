import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<void> _LaunchURL(String urlString) async {
    final Uri _urlString = Uri.parse(urlString);
    if (!await launchUrl(_urlString)) {
      throw Exception('Could not launch $_urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.teal,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const CircleAvatar(
                radius: 70,
                backgroundImage: NetworkImage(
                  'https://img.odcdn.com.br/wp-content/uploads/2019/12/20191216073318.jpg',
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Cézar Chimpanzé da Silva',
                style: TextStyle(
                  fontSize: 30.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Cobaia de Laboratório',
                style: TextStyle(
                  fontSize: 20.0,
                  color: Colors.teal.shade900,
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 20.0,
                width: 150.0,
                child: Divider(color: Colors.teal.shade100),
              ),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  onTap: () {
                    _LaunchURL('tel:64999999999');
                  },
                  leading: Icon(Icons.phone, color: Colors.teal),
                  title: Text(
                    '(64)99999-9999',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                      color: Colors.teal.shade900,
                    ),
                  ),
                ),
              ),
              Card(
                margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  onTap: () {
                    _LaunchURL('mailto:Cezarsilva@gmail.com?subject=Contato via App&body=Olá Cézar! Gostaria de falar sobre alguma coisa, ...');
                  },
                  leading: Icon(Icons.email, color: Colors.teal),
                  title: Text(
                    'Cezarsilva@gmail.com',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                      color: Colors.teal.shade900,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
