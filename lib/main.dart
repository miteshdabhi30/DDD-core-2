import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/core/di/injection.dart';
import 'package:untitled/core/env/app_environment.dart';
import 'package:untitled/core/env/env.dart';
import 'package:untitled/features/counter/binding/counter_binding.dart';
import 'package:untitled/features/counter/ui/counter_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Env.init(AppEnvironment.dev);
  await init();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: CounterBinding(),
      home: CounterScreen(),

    );
  }
}
