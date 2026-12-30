import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:sampleblocpatternanddriftwithsinglestate/views/galaxies_screen/galaxies_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const GalaxiesScreen(),
    );
  }
}