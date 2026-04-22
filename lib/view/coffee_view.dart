import 'package:flutter/material.dart';
import 'package:day39/controller/coffee_controller.dart';

class CoffeeView extends StatefulWidget {
  const CoffeeView({super.key});

  @override
  State<CoffeeView> createState() => _CoffeeViewState();
}

class _CoffeeViewState extends State<CoffeeView> {
  final CoffeeController _controller = CoffeeController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Roast Master 3000")),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon color updates based on the exact seconds
                Icon(Icons.coffee_maker, size: 120, color: _getRoastColor()),
                const SizedBox(height: 20),
                Text(_controller.level, 
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.brown)),
                Text("${_controller.time}s", style: const TextStyle(fontSize: 50)),
                
                const SizedBox(height: 40),
                
                // START BUTTON
                ElevatedButton.icon(
                  onPressed: _controller.isRunning ? null : () => _controller.startRoasting(),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text("START ROASTING"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[100]),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FloatingActionButton(
                      onPressed: () => _controller.previousStage(),
                      child: const Icon(Icons.arrow_back),
                    ),
                    ElevatedButton(
                      onPressed: () => _controller.resetRoast(),
                      child: const Text("RESET"),
                    ),
                    FloatingActionButton(
                      onPressed: () => _controller.nextStage(),
                      child: const Icon(Icons.arrow_forward),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }

  // UI LOGIC: Mapping seconds to colors
  Color _getRoastColor() {
    if (_controller.time < 20) return Colors.green;
    if (_controller.time < 30) return Colors.brown[200]!; // Light Brown
    if (_controller.time < 40) return Colors.brown[400]!; // Brown
    return Colors.brown[900]!; // Dark Brown
  }
}