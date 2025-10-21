import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_provider.dart';
import 'package:get/get.dart';
import 'toggle_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CounterProvider>().count;
    final colorValue = context.watch<ColorProvider>().value;
    final currentColor = context.watch<ColorProvider>().currentColor;
    final ToggleController toggleController = Get.put(ToggleController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text("Provider Example"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //  Count text
          Text('$count', style: const TextStyle(fontSize: 32)),

          const SizedBox(height: 20),

          //  Colorful box (only slider controls color)
          Container(
            height: 150,
            width: 150,
            color: currentColor,
            alignment: Alignment.center,
          ),

          const SizedBox(height: 30),

          //  Slider — controls only color
          Slider(
            value: colorValue,
            onChanged: (newValue) {
              context.read<ColorProvider>().update(newValue);
            },
          ),
          const SizedBox(height: 30),

          Obx(() => Column(
  children: [
    Switch(
      value: toggleController.isOn.value,
      onChanged: (value) {
        toggleController.toggle();
      },
    ),
    Text(
      toggleController.isOn.value ? "Switch is ON" : "Switch is OFF",
      style: const TextStyle(fontSize: 18),
    ),
  ],
)),

        ],
      ),

      // Increment Button
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "Add",
            onPressed: () {
              context.read<CounterProvider>().increment();
            },
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 10),
          // Decrement Button
          FloatingActionButton(
            heroTag: "Remove",
            onPressed: () {
              context.read<CounterProvider>().decrement();
            },
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
