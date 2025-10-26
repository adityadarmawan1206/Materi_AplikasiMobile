import 'package:flutter/material.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Halaman Utama',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  bool isFabOpen = false;
  late AnimationController _controller;
  late Animation<double> _animateIcon;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 250));
    _animateIcon = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  void toggleFab() {
    if (isFabOpen) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      isFabOpen = !isFabOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard SMP Negeri 00 Tangerang"),
        backgroundColor: const Color.fromARGB(255, 95, 165, 222),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              accountName: Text('Aditya Darmawan',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: Text('adityadarmawan26@admin.smp.belajar.id'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://i.ibb.co/JFn050SJ/bf3cec25945374a0a403d1765e9d6474.jpg',
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔵 Profil Sekolah
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFB3E5FC),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueAccent.withOpacity(0.4),
                    blurRadius: 6,
                    offset: const Offset(3, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: Colors.lightBlue.shade700, width: 3),
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: NetworkImage(
                            'https://i.ibb.co/JFn050SJ/bf3cec25945374a0a403d1765e9d6474.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "SMP Negeri 00 Tangerang",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Kelas: 7 (Tujuh)",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🔷 Menu Dashboard
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildMenuCard(
                  context,
                  title: "Daftar Mata Pelajaran",
                  icon: Icons.book,
                  color: Colors.lightBlue,
                  page: const SubjectPage(),
                ),
                _buildMenuCard(
                  context,
                  title: "Jadwal Pelajaran",
                  icon: Icons.calendar_month,
                  color: Colors.green,
                  page: const SchedulePage(),
                ),
                _buildMenuCard(
                  context,
                  title: "Daftar Guru",
                  icon: Icons.person_pin,
                  color: Colors.orange,
                  page: const TeacherPage(),
                ),
                _buildMenuCard(
                  context,
                  title: "Tata Usaha",
                  icon: Icons.apartment,
                  color: Colors.purple,
                  page: const AdministrationPage(),
                ),
              ],
            ),
          ],
        ),
      ),

      // 🧭 FloatingActionButton dengan dua menu
      floatingActionButton: Stack(
        alignment: Alignment.bottomRight,
        children: [
          if (isFabOpen) ...[
            // 🕒 Tombol Pengingat
            Positioned(
              bottom: 130,
              right: 0,
              child: _buildSmallFab(
                icon: Icons.alarm,
                label: 'Pengingat / Alarm',
                color: Colors.redAccent,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ReminderPage()),
                  );
                  toggleFab();
                },
              ),
            ),

            // 📝 Tombol Tugas
            Positioned(
              bottom: 70,
              right: 0,
              child: _buildSmallFab(
                icon: Icons.assignment,
                label: 'Tugas Sekolah',
                color: Colors.teal,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TaskPage()),
                  );
                  toggleFab();
                },
              ),
            ),
          ],

          // 🔵 FAB utama
          FloatingActionButton(
            onPressed: toggleFab,
            backgroundColor: Colors.blue,
            child: AnimatedIcon(
              icon: AnimatedIcons.menu_close,
              progress: _animateIcon,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Widget Kartu Menu
  Widget _buildMenuCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Color color,
      required Widget page}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => page,
            transitionsBuilder: (_, animation, __, child) {
              return ScaleTransition(
                scale:
                    CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
                child: child,
              );
            },
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: color.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(3, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 FAB kecil untuk submenu
  Widget _buildSmallFab({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ScaleTransition(
      scale: CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(label,
                style: const TextStyle(color: Colors.white, fontSize: 12)),
          ),
          FloatingActionButton(
            heroTag: label,
            mini: true,
            backgroundColor: color,
            onPressed: onPressed,
            child: Icon(icon, size: 20),
          ),
        ],
      ),
    );
  }
}

// 🧾 Halaman Dummy
class SubjectPage extends StatelessWidget {
  const SubjectPage({super.key});
  @override
  Widget build(BuildContext context) =>
      _simplePage(context, "Daftar Mata Pelajaran");
}

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});
  @override
  Widget build(BuildContext context) =>
      _simplePage(context, "Jadwal Pelajaran");
}

class TeacherPage extends StatelessWidget {
  const TeacherPage({super.key});
  @override
  Widget build(BuildContext context) =>
      _simplePage(context, "Daftar Guru");
}

class AdministrationPage extends StatelessWidget {
  const AdministrationPage({super.key});
  @override
  Widget build(BuildContext context) =>
      _simplePage(context, "Tata Usaha");
}

class ReminderPage extends StatelessWidget {
  const ReminderPage({super.key});
  @override
  Widget build(BuildContext context) =>
      _simplePage(context, "Pengingat / Alarm Jadwal");
}

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});
  @override
  Widget build(BuildContext context) =>
      _simplePage(context, "Daftar Tugas Sekolah");
}

Widget _simplePage(BuildContext context, String title) {
  return Scaffold(
    appBar: AppBar(title: Text(title), backgroundColor: Colors.blue),
    body: Center(
      child: Text(title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    ),
  );
}
