import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'project/home.dart';
import 'project/add.dart';
import 'project/update.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: FirebaseOptions(
    apiKey: "AIzaSyAtzd8dVmH-qe49DZ4CAd_sogLiTI8OA_wE",
    projectId: "flutter-web-connection-1aebc",
    messagingSenderId: "77138974508",
    appId: "1:77138974508:web:7e154bdc718f0be5873e89",
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      routes: {
        '/': (context) => HomePage(),
        '/add': (context) => AddUser(),
        '/update': (context) => UpdateUser(),
      },
      initialRoute: '/',
    );
  }
}
