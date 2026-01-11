import 'package:flutter/material.dart';
import 'order_page.dart';
import 'my_tickets.dart';
import 'profile.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int index = 0;

  final pages = const [
    HomePage(),
    MyTicketsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.confirmation_num), label: "My Tickets"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/* ===========================
   HOME PAGE
=========================== */

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _header(),
          const SizedBox(height: 16),
          _promoCard(),
          const SizedBox(height: 24),
          _categories(),
          const SizedBox(height: 24),
          _popularTickets(context),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  /* ===== HEADER ===== */
  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff4A6CF7), Color(0xff9333EA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Hello, User! 👋",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Find your next amazing experience",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search),
                hintText: "Search tickets",
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /* ===== PROMO CARD ===== */
  Widget _promoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xffF97316), Color(0xffEC4899)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Special Promo! 🎉",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "Get 20% off your first ticket purchase",
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: const Text("Claim Now"),
            ),
          ],
        ),
      ),
    );
  }

  /* ===== CATEGORIES ===== */
  Widget _categories() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Categories",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _categoryItem(Icons.music_note, "Concert", Colors.blue),
              const SizedBox(width: 12),
              _categoryItem(Icons.event, "Event", Colors.purple),
            ],
          ),
        ],
      ),
    );
  }

  Widget _categoryItem(IconData icon, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  /* ===== POPULAR TICKETS (5 DATA) ===== */
  Widget _popularTickets(BuildContext context) {
    final tickets = [
      _ticket("Summer Music Festival 2026", "Jan 15, 2026", "Jakarta Convention Center", 250000),
      _ticket("Jazz Night Under The Stars", "Jan 20, 2026", "Senayan Park", 200000),
      _ticket("Rock Arena Live", "Feb 2, 2026", "ICE BSD", 300000),
      _ticket("EDM Party Nation", "Feb 10, 2026", "Ancol Beach", 275000),
      _ticket("Indie Music Showcase", "Mar 1, 2026", "M Bloc Space", 150000),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Popular Tickets",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text("See All", style: TextStyle(color: Colors.deepPurple)),
            ],
          ),
          const SizedBox(height: 12),
          ...tickets.map((e) => _ticketCard(context, e)).toList(),
        ],
      ),
    );
  }

  Map<String, dynamic> _ticket(
      String title, String date, String location, int price) {
    return {
      "title": title,
      "date": date,
      "location": location,
      "price": price,
    };
  }

  Widget _ticketCard(BuildContext context, Map<String, dynamic> t) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.music_note),
        ),
        title: Text(t["title"], maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${t["date"]}"),
            Text(t["location"]),
            Row(
              children: const [
                Icon(Icons.star, size: 14, color: Colors.amber),
                Text(" 4.8"),
              ],
            ),
          ],
        ),
        trailing: Text(
          "Rp ${t["price"]}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => OrderPage(
                title: t["title"],
                date: t["date"],
                location: t["location"],
                price: t["price"],
              ),
            ),
          );
        },
      ),
    );
  }
}
