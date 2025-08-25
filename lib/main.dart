import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Tiketinaja",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

// =================== HOME SCREEN ===================
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tikettin Ajaa")),
      body: Column(
        children: [
          // Banner Wisata / Bus
          Container(
            height: 200,
            width: double.infinity,
            child: Image.network(
              "https://tse3.mm.bing.net/th/id/OIP.gvi-tbjI5H2t3waaL5t_fQHaE8?pid=Api&P=0&h=220",
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 10),

          // Menu Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              children: [
                buildMenu(Icons.directions_bus, "Pesan Tiket"),
                buildMenu(Icons.schedule, "Jadwal Bus"),
                buildMenu(Icons.local_offer, "Promo"),
                buildMenu(Icons.location_on, "Tujuan"),
                buildMenu(Icons.card_travel, "Paket Wisata"),
                buildMenu(Icons.help, "Bantuan"),
                buildMenu(Icons.star, "Favorit"),
                buildMenu(Icons.history, "Riwayat"),
                buildMenu(Icons.info, "Tentang"),
              ],
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Detail"),
        ],
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => ProfileScreen()));
          } else if (index == 2) {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => DetailScreen()));
          }
        },
      ),
    );
  }

  // Fungsi bikin menu
  Widget buildMenu(IconData icon, String title) {
    return Card(
      child: InkWell(
        onTap: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            SizedBox(height: 5),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// =================== PROFILE SCREEN ===================
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        leading: BackButton(),
        actions: [Icon(Icons.menu)],
      ),
      body: Column(
        children: [
          // Profile User
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                      "https://images.unsplash.com/photo-1527980965255-d3b416303d12"),
                ),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Budi Santoso",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("budi@email.com"),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),

          // Menu Profile
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [Icon(Icons.settings, size: 40), Text("Pengaturan")],
              ),
              Column(
                children: [Icon(Icons.history, size: 40), Text("Riwayat")],
              ),
              Column(
                children: [Icon(Icons.logout, size: 40), Text("Logout")],
              ),
            ],
          ),
          Divider(),

          // List Riwayat Tiket
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.directions_bus),
                  title: Text("Jakarta → Bandung"),
                  subtitle: Text("20 Agustus 2025 | Rp 120.000"),
                ),
                ListTile(
                  leading: Icon(Icons.directions_bus),
                  title: Text("Bandung → Yogyakarta"),
                  subtitle: Text("5 Juli 2025 | Rp 250.000"),
                ),
                ListTile(
                  leading: Icon(Icons.directions_bus),
                  title: Text("Surabaya → Bali"),
                  subtitle: Text("12 Juni 2025 | Rp 300.000"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =================== DETAIL SCREEN ===================
class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Tiket"),
        leading: BackButton(),
        actions: [Icon(Icons.menu)],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network("https://tse1.mm.bing.net/th/id/OIP.mjvwOV3KfAwqw-4cQz4GOgHaEK?pid=Api&P=0&h=220",
                fit: BoxFit.cover),
            SizedBox(height: 10),
            Text("Jakarta → Yogyakarta",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text("Tanggal: 15 September 2025"),
            Text("Jam: 07:00 WIB"),
            Text("Harga: Rp 250.000"),
            Divider(),
            Text(
             "Deskripsi:", 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
                "Bus Executive AC, kursi nyaman 2-2, tersedia toilet dan WiFi gratis. "
                "Perjalanan diperkirakan 8-9 jam."),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.shopping_cart),
              label: Text("Pesan Tiket Sekarang"),
              style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50)),
            ),
          ],
        ),
      ),
    );
  }
}
