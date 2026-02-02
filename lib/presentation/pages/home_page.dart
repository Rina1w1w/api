import 'package:flutter/material.dart';
import '../../core/di/service_locator.dart';
import '../../domain/repositories/fact_repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> 
{
  String fact = 'Нажмите кнопку';

  Future loadFact() async 
  {
    final repo = sl<FactRepository>();
    final result = await repo.getFact();
    setState(() => fact = result.text);
  }

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      appBar: AppBar(title: const Text('Random Fact')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(fact, textAlign: TextAlign.center),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: loadFact,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}