import 'package:flutter/material.dart';

void main() => runApp(const TravelGoApp());

class TravelGoApp extends StatelessWidget {
  const TravelGoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TrevelGo',
        theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
        home: const LoginScreen(),
      );
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Welcome to', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 8),
              const Text('PRAKTIKUM PAB 2026', style: TextStyle(fontSize: 16, color: Colors.black54)),
              const SizedBox(height: 24),
              const Text('1462300109', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 32),
              const CircleAvatar(radius: 65, backgroundColor: Colors.orangeAccent, backgroundImage: AssetImage('assets/foto_profile.jpg')),
              const SizedBox(height: 32),
              const Text('Yonathan Valentino', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HomeScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFA2E4B8), minimumSize: const Size(260, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)), elevation: 0),
                child: const Text('Masuk', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ],
          ),
        ),
      );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Map<String, String>> hotels = const [
    {'name': 'Grand Lumina Resort', 'location': 'Bali, Indonesia', 'price': 'Rp 1.500.000', 'image': 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=500&q=80', 'desc': 'Nikmati kemewahan bintang lima dengan akses langsung ke pantai pribadi yang eksotis dan menenangkan mata.'},
    {'name': 'The Oasis Hotel', 'location': 'Jakarta, Indonesia', 'price': 'Rp 850.000', 'image': 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=500&q=80', 'desc': 'Pilihan terbaik hunian modern di pusat kota, dekat dengan berbagai pusat perbelanjaan dan kuliner legendaris.'},
    {'name': 'Mountain View Cabin', 'location': 'Bandung, Indonesia', 'price': 'Rp 1.200.000', 'image': 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?w=500&q=80', 'desc': 'Kabin kayu estetik di perbukitan yang sejuk, sangat cocok untuk menyendiri dari hiruk-pikuk perkotaan.'},
    {'name': 'Sea Breeze Villa', 'location': 'Lombok, Indonesia', 'price': 'Rp 2.000.000', 'image': 'https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=500&q=80', 'desc': 'Villa privat mewah dengan kolam renang infinity yang menghadap langsung ke panorama samudra.'},
    {'name': 'Skyline Executive Suites', 'location': 'Surabaya, Indonesia', 'price': 'Rp 950.000', 'image': 'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=500&q=80', 'desc': 'Kombinasi sempurna antara kenyamanan bisnis dan kemewahan urban di jantung kota Surabaya.'},
    {'name': 'Green Valley Eco Lodge', 'location': 'Yogyakarta, Indonesia', 'price': 'Rp 700.000', 'image': 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?w=500&q=80', 'desc': 'Penginapan ramah lingkungan yang dikelilingi oleh persawahan asri dan suasana pedesaan yang tenang.'},
    {'name': 'Borobudur Heritage Hotel', 'location': 'Magelang, Indonesia', 'price': 'Rp 1.800.000', 'image': 'https://images.unsplash.com/photo-1546548970-71785318a17b?w=500&q=80', 'desc': 'Akomodasi klasik bernuansa budaya luhur dengan pemandangan langsung ke kemegahan Candi Borobudur.'},
    {'name': 'Pine Forest Glamping', 'location': 'Bogor, Indonesia', 'price': 'Rp 1.100.000', 'image': 'https://images.unsplash.com/photo-1533759413974-9e15f3b745ac?w=500&q=80', 'desc': 'Rasakan sensasi berkemah mewah di tengah hutan pinus yang berkabut dan menyegarkan pikiran.'},
    {'name': 'Raja Ampat Dive Resort', 'location': 'Papua, Indonesia', 'price': 'Rp 3.500.000', 'image': 'https://images.unsplash.com/photo-1506929562872-bb421503ef21?w=500&q=80', 'desc': 'Resort eksklusif untuk para pecinta selam dengan keindahan bawah laut terbaik di dunia tepat di depan kamar Anda.'},
    {'name': 'Majestic Cliff Villa', 'location': 'Uluwatu, Indonesia', 'price': 'Rp 2.800.000', 'image': 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=500&q=80', 'desc': 'Villa mewah di atas tebing Uluwatu yang menawarkan pemandangan matahari terbenam paling spektakuler.'},
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildHomeBody(),
      _buildBookingBody(),
      _buildProfileBody(),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('TrevelGo', style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 26, letterSpacing: 1.2)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.blueAccent),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: 'Booking'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHomeBody() => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(16.0),
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=800&q=80'), fit: BoxFit.cover),
              ),
              child: Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withOpacity(0.6), Colors.transparent])),
                padding: const EdgeInsets.all(16),
                alignment: Alignment.bottomLeft,
                child: const Text('Jelajahi Dunia Bersama Kami ✨', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Rekomendasi Penginapan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.8),
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                final hotel = hotels[index];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(hotel: hotel))),
                  child: Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(hotel['image']!, height: 100, width: double.infinity, fit: BoxFit.cover),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(hotel['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.location_on, size: 12, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Expanded(child: Text(hotel['location']!, style: const TextStyle(color: Colors.grey, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('${hotel['price']!}/malam', style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      );

  Widget _buildBookingBody() => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?w=800&q=80'), fit: BoxFit.cover),
                ),
                child: Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withOpacity(0.6), Colors.transparent])),
                  padding: const EdgeInsets.all(20),
                  alignment: Alignment.bottomLeft,
                  child: const Text('Featured Suite Room', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Row(children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 12), Text('Pemesanan Unggulan Berhasil! 🏨✈️')]), backgroundColor: Colors.green, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFDCDCDC), minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
              child: const Text('Book Now', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
          ],
        ),
      );

  Widget _buildProfileBody() => Stack(
        children: [
          Positioned(
            top: -140, left: -40, right: -40,
            child: Container(height: 280, decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.12), shape: BoxShape.circle)),
          ),
          Positioned(
            bottom: -140, left: -40, right: -40,
            child: Container(height: 280, decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.12), shape: BoxShape.circle)),
          ),
          Column(
            children: [
              const SizedBox(height: 24),
              const Text('Profile', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent, letterSpacing: 1.1)),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 4), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))]),
                child: const CircleAvatar(radius: 55, backgroundColor: Colors.grey, backgroundImage: AssetImage('assets/foto_profile.jpg')),
              ),
              const SizedBox(height: 40),
              _buildProfileItem(Icons.person_outline, 'Yonathan Valentino', true),
              _buildProfileItem(Icons.phone_android_outlined, '1462300109', false),
              _buildProfileItem(Icons.mail_outline, 'pab2026@gmail.com', false),
              _buildProfileItem(Icons.location_on_outlined, 'Surabaya', false),
              _buildProfileItem(Icons.camera_alt_outlined, 'yonathan_val', false),
            ],
          ),
        ],
      );

  Widget _buildProfileItem(IconData icon, String text, bool isFirst) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: isFirst ? const BorderSide(color: Colors.black12, width: 0.8) : BorderSide.none,
            bottom: const BorderSide(color: Colors.black12, width: 0.8),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15),
        child: Row(
          children: [
            Icon(icon, color: Colors.blueAccent, size: 26),
            const SizedBox(width: 24),
            Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
          ],
        ),
      );
}

class DetailScreen extends StatelessWidget {
  final Map<String, String> hotel;
  const DetailScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text(hotel['name']!, style: const TextStyle(fontWeight: FontWeight.bold)), backgroundColor: Colors.white, elevation: 0, foregroundColor: Colors.black),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(hotel['image']!, height: 250, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hotel['name']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.grey, size: 18),
                      const SizedBox(width: 4),
                      Text(hotel['location']!, style: const TextStyle(color: Colors.grey, fontSize: 16)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(hotel['desc']!, style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.5)),
                  const SizedBox(height: 24),
                  Text(hotel['price']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                ],
              ),
            ),
            const Spacer(),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Row(children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 12), Text('Pemesanan Anda berhasil diproses! 🏨✈️')]), backgroundColor: Colors.green, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, minimumSize: const Size(double.infinity, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  child: const Text('Book Now', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      );
}