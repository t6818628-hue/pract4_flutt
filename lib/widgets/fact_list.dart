import 'package:flutter/material.dart';
import '../services/fact_service.dart';

class FactList extends StatefulWidget {
  const FactList({super.key});

  @override
  State<FactList> createState() => _FactListState();
}

class _FactListState extends State<FactList> {
  final _factService = FactService();
  List<String> _facts = [];
  bool _isLoading = false;

  Future<void> _loadFact() async {
    setState(() => _isLoading = true);
    final facts = await _factService.fetchFacts();
    setState(() {
      _facts.addAll(facts);
      _isLoading = false;
    });
  }

  void _deleteFact(int index) {
    setState(() {
      _facts.removeAt(index);
    });
  }
@override
Widget build(BuildContext context) {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: _isLoading ? null : _loadFact,
          child: Text('Загрузить новый'),
        ),
      ),
      Text('Фактов: ${_facts.length}'),
      Expanded(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _facts.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onHorizontalDragEnd: (details) {
                      if (details.primaryVelocity! < 0) {
                        _deleteFact(index);
                      }
                    },
                    child: ListTile(
                      title: Text(_facts[index]),
                      subtitle: const Text('Интересный факт'),
                      leading: const Icon(Icons.lightbulb_outline),
                    ),
                  );
                },
              ),
      ),
    ],
  );
}
}