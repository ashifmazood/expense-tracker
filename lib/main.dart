import 'package:expense_tracker/Auth%20provider/provider.dart';
import 'package:expense_tracker/dtpassing_screen.dart';
import 'package:expense_tracker/firebase_options.dart';
import 'package:expense_tracker/home_screen.dart';
import 'package:expense_tracker/models%20and%20provider/exp_provider.dart';
import 'package:expense_tracker/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ExpProvider(),),
        ChangeNotifierProvider(create: (context) =>  AuthProvider(),)
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
         
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        debugShowCheckedModeBanner: false,
        home: Splashscreen()
      ),
    );
  }
}

