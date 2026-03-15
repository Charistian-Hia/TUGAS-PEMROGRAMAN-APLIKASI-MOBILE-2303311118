import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Counter Saya',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Halaman Utama Counter'),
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
  // INI ADALAH STATE KITA
  int _counter = 0;
  // Method untuk menambah nilai counter
  void _incrementCounter() {
    setState(() {
      // Di dalam setState, kita ubah nilai state-nya.
      _counter++;
    });
  }

  // Method untuk mengurangi nilai counter
  void _decrementCounter() {
    setState(() {
      // Pastikan counter tidak menjadi negatif
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  // method untuk mereset counter ke 0
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        // Kolom untuk menyusun teks counter dan baris tombol
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Kamu telah menekan tombol sebanyak:'),
            Text(
              '$_counter',
              // Menampilkan nilai state _counter
              style:
                  Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: _counter < 5 ? Colors.black : Colors.red,
                  ) ??
                  Theme.of(context)
                      .textTheme
                      .headlineMedium!, // Warna teks berubah berdasarkan nilai counter
            ),
            const SizedBox(height: 20), // Memberi jarak
            // Baris untuk menyusun tombol secara horizontal
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: ElevatedButton(
                    onPressed: _incrementCounter,
                    // Aksi tombol
                    child: const Text('Tambah'),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: ElevatedButton(
                    onPressed: _decrementCounter,
                    // Aksi tombol
                    child: const Text('Kurang'),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: ElevatedButton(
                    onPressed: _resetCounter,
                    // Aksi tombol
                    child: const Text('Reset'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
