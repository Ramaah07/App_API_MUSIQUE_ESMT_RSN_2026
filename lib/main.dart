import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appmusique/viewmodels/music_view_model.dart';
import 'package:appmusique/views/music_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MusicViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'App Musique',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          appBarTheme: const AppBarTheme(elevation: 4, centerTitle: true),
        ),
        home: const MusicView(),
      ),
    );
  }
}
