import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: isDark ? Colors.grey[900] : Colors.grey[100],
        body: SafeArea(
          child: Column(
            children: [
              // Header dengan Hero Avatar
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [Colors.deepPurple, Colors.indigo]
                        : [Colors.blue, Colors.blueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(30),
                  ),
                ),
                padding:
                    const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                child: Column(
                  children: [
                    Hero(
                      tag: "profile-avatar",
                      child: const CircleAvatar(
                        radius: 55,
                        backgroundImage:
                            NetworkImage("https://i.pravatar.cc/300"),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "Muhammad Revaldo",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Informatika | Universitas Mulawarman",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: isDark ? Colors.indigo : Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text("Edit Profile"),
                    )
                  ],
                ),
              ),

              // TabBar
              const TabBar(
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.blue,
                tabs: [
                  Tab(icon: Icon(Icons.person), text: "About"),
                  Tab(icon: Icon(Icons.photo), text: "Gallery"),
                  Tab(icon: Icon(Icons.contact_mail), text: "Contact"),
                ],
              ),

              // Isi Tab dengan AnimatedContainer
              Expanded(
                child: TabBarView(
                  children: [
                    // About
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.all(20),
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        elevation: 5,
                        child: const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            "Halo, saya Revaldo 👋\n\n"
                            "Mahasiswa Informatika Universitas Mulawarman. "
                            "Saya suka teknologi, analisis data, dan pengembangan aplikasi mobile dengan Flutter.",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ),

                    // Gallery
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOutCubic,
                      padding: const EdgeInsets.all(20),
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: 9,
                        itemBuilder: (context, index) {
                          return Hero(
                            tag: "img-$index",
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                "https://picsum.photos/200?random=$index",
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Contact
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.decelerate,
                      padding: const EdgeInsets.all(20),
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        elevation: 5,
                        child: Column(
                          children: const [
                            ListTile(
                              leading: Icon(Icons.email, color: Colors.blue),
                              title: Text("Email"),
                              subtitle: Text("revaldo@gmail.com"),
                            ),
                            Divider(),
                            ListTile(
                              leading: Icon(Icons.phone, color: Colors.blue),
                              title: Text("Telepon"),
                              subtitle: Text("+62 812 3456 7890"),
                            ),
                            Divider(),
                            ListTile(
                              leading: Icon(Icons.location_on, color: Colors.blue),
                              title: Text("Lokasi"),
                              subtitle: Text("Samarinda, Indonesia"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}