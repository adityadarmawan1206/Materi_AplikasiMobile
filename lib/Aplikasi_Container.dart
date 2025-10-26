import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Aplikasi Container",
      theme: ThemeData(primarySwatch: Colors.red),
      home: const SplashScreen(),
    );
  }
}

//////////////////////////////////////////////////////////////
// ✅ SPLASH SCREEN AWAL
//////////////////////////////////////////////////////////////
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade300,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.apps, size: 90, color: Color.fromARGB(255, 21, 126, 155)),
            const SizedBox(height: 20),
            const Text(
              "Selamat Datang!",
              style: TextStyle(fontSize: 26, color: Color.fromARGB(255, 22, 226, 253)),
            ),
            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeContainer()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text("Masuk Aplikasi"),
            ),
          ],
        ),
      ),
    );
  }
}


class HomeContainer extends StatelessWidget {
  const HomeContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Aplikasi Container"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildTopCard("Menu 1", "https://i.ibb.co.com/hxFhZVRn/download.jpg"),
                buildTopCard("Menu 2", "https://i.ibb.co.com/xSBSqLfq/download.jpg"),
                buildTopCard("Menu 3", "https://i.ibb.co.com/MkdzN6Sw/download.jpg"),
              ],
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const HalamanA()));
              },
              child: const Text("Pergi ke Halaman A"),
            ),

            const SizedBox(height: 50),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildVerticalCard("Foto 1", "https://i.ibb.co/0CQqLpr/profile.png"),
                  const SizedBox(height: 16),
                  buildVerticalCard("Foto 2", "https://i.ibb.co/0CQqLpr/profile.png"),
                  const SizedBox(height: 16),
                  buildVerticalCard("Foto 3", "https://i.ibb.co/0CQqLpr/profile.png"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTopCard(String title, String imageUrl) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(radius: 22, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget buildVerticalCard(String title, String imageUrl) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: double.infinity,
      height: 80,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.purple, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 25, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(width: 14),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}


class HalamanA extends StatelessWidget {
  const HalamanA({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman A"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text("Pergi ke Halaman B"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SplashToPageB()),
            );
          },
        ),
      ),
    );
  }
}


class SplashToPageB extends StatefulWidget {
  const SplashToPageB({super.key});

  @override
  State<SplashToPageB> createState() => _SplashToPageBState();
}

class _SplashToPageBState extends State<SplashToPageB> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HalamanB()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}


class HalamanB extends StatelessWidget {
  const HalamanB({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman B"),
        backgroundColor: Colors.purple,
      ),
      body: const Center(
        child: Text("Ini Halaman B!",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
