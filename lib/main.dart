import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CIS 3334 Tip Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Tip Calculator App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController _billController = TextEditingController();
  double _totalTip = 0.00;
  bool _outstandingService = false;

  void _calculateTip() {
    setState(() {
      double billAmount = double.tryParse(_billController.text) ?? 0.0;

      if (_outstandingService) {
        _totalTip = billAmount * 0.20;
      } else {
        _totalTip = billAmount * 0.15;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Tip Calculator',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: _billController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter bill amount',
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Outstanding Service'),
                Switch(
                  value: _outstandingService,
                  onChanged: (bool value) {
                    setState(() {
                      _outstandingService = value;
                    });
                  },
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _calculateTip,
              child: Text('Calculate Tip'),
            ),
            Text(
              'Total Tip: \$${_totalTip}',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
