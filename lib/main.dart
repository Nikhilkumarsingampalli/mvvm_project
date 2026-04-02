import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mvvm_project/viewmodels/auth_viewmodel.dart';
import 'package:mvvm_project/views/login_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewmodel()),
      ],
      child: MyApp(),
    ),
    );
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}


