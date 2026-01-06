import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/features/counter/controller/counter_controller.dart';

class CounterScreen extends StatelessWidget {
  CounterScreen({super.key});

  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter Screen")),
      body: Column(children: [Obx(() => Text(controller.count.toString()))]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.increment();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
