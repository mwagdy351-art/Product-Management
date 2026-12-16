import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'task_provider.dart';
import 'home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final taskProvider = TaskProvider();
  await taskProvider.initAndLoad();

  runApp(
    ChangeNotifierProvider.value(
      value: taskProvider,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tasks App',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blue,
        ),
        home: const HomeScreen(),
      ),
    ),
  );
}