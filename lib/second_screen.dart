import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learning/provider_class.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Number Change Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<NumberProviderModel>(
              builder: (context, model, child) {
                return Text(
                  "Your Number is ${model.readNumber()}",
                  style: TextStyle(fontSize: 30),
                );
              },
            ),
            Consumer<NumberProviderModel>(
              builder: (context, model, child) {
                return FilledButton(
                  onPressed: () {
                    model.incareseNumber(1);
                  },
                  child: Text("Incrase Number"),
                );
              },
            ),
            Consumer<NumberProviderModel>(
              builder: (context, model, child) {
                return FilledButton(
                  onPressed: () {
                    model.decraseNumber(1);
                  },
                  child: Text("Decrase Number"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
