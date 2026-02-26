import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController input1Controller = TextEditingController();
  final TextEditingController input2Controller = TextEditingController();

  String hasil = "0";

  void hitungJumlah() {
    setState(() {
      int angka1 = int.tryParse(input1Controller.text) ?? 0;
      int angka2 = int.tryParse(input2Controller.text) ?? 0;
      int jumlah = angka1 + angka2;
      hasil = jumlah.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Penjumlahan Sederhana"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: input1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Input Angka 1",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: input2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Input Angka 2",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: hitungJumlah,
              child: const Text("Hitung"),
            ),
            const SizedBox(height: 20),
            Text(
              "Hasil: $hasil",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}