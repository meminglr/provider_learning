import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_learning/provider_class.dart';
import 'package:provider_learning/second_screen.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Namber')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<NumberProviderModel>(
              builder: (context, model, child) {
                return Text(
                  "Your namber is ${model.readNumber()}",
                  style: TextStyle(fontSize: 30),
                );
              },
            ),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                );
              },
              child: Text("Go To Change Number Screen"),
            ),
          ],
        ),
      ),
    );
  }
}
