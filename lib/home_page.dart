
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_service.dart';
class HomePage extends StatelessWidget {
final _auth= AuthService(); 
HomePage({super.key});

@override
Widget build (BuildContext context) {
final user = FirebaseAuth.instance.currentUser;
return Scaffold(
appBar: AppBar(title: const Text ('Главная страница'), actions: [
IconButton(
icon: const Icon (Icons.logout),
onPressed: () async {
await _auth.signOut();
Navigator.restorablePushReplacementNamed(context, "login");
},
),
],),
body: Center(
child: Text('Добро пожаловать, ${user?.email ?? 'Гость'}!'),
),
);
}
}