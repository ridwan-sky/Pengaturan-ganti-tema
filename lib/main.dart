import 'package:flutter/material.dart';
import 'package:pertemuan8/tema_model.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(create: (context) => Tema(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Tema>(
      builder: (context, value, child) {
        return MaterialApp(
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.tema,
          home: HomePages(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

class HomePages extends StatelessWidget {
  HomePages({super.key});
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final pro = Provider.of<Tema>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan Ganti Tema"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Tema Gelap"),
                const SizedBox(width: 10),
                Switch(
                  value: pro.temaGelap,
                  onChanged: (value) {
                    pro.saklar(value);
                  },
                ),
              ],
            ),

            const SizedBox(height: 40),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Masukan Nama Anda",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                pro.simpanNama(_controller.text);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Nama berhasil disimpan")),
                );
              },
              child: const Text("Simpan Nama"),
            ),

            const SizedBox(height: 25),

            Text(
              "Nama tersimpan: ${pro.nama}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
