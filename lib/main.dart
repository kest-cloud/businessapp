import 'package:businessesapp/core/di_manual.dart';
import 'package:businessesapp/features/presentation/notifier/business_notifier.dart';
import 'package:businessesapp/features/presentation/view/business_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  await setUp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: getIt<BusinessNotifier>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Business Cards',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const BusinessPage(),
    );
  }
}
