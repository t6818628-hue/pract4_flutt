import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'interceptors/logging_interceptor.dart';
import 'widgets/fact_list.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupService();
  runApp(const FactApp());
}

void setupService() {
  GetIt.instance.registerLazySingleton(
    () => Dio(
      BaseOptions(
        baseUrl: 'https://api.api-ninjas.com/v1/',
        headers: {'X-Api-Key': 'ВwalRezDAw8aw3VtC7tsjxO9y7wJAwbR6aQyeMZGy'},
      ),
    )..interceptors.addAll([
        LoggingInterceptor(),
        PrettyDioLogger(),
      ]),
  );
}

class FactApp extends StatelessWidget {
  const FactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Интересные факты',
      home: Scaffold(
        appBar: AppBar(title: const Text('Факты')),
        body: const FactList(),
      ),
    );
  }
}