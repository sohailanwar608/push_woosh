import 'package:flutter/material.dart';
import 'package:pushwoosh_demo/flavor/flavor_config.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyApp (${FlavorConfig.instance.name})',
      home: const MyHomePage(title: 'Production App'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Environment: ${FlavorConfig.instance.name}')),
    );
  }
}
