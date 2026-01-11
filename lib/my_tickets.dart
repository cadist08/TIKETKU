import 'package:flutter/material.dart';
import 'ticket_model.dart';
import 'db_helper.dart';

class MyTicketsPage extends StatefulWidget {
  const MyTicketsPage({super.key});

  @override
  State<MyTicketsPage> createState() => _MyTicketsPageState();
}

class _MyTicketsPageState extends State<MyTicketsPage> {
  List<Ticket> myTickets = [];

  @override
  void initState() {
    super.initState();
    _loadTickets();
  }

  Future<void> _loadTickets() async {
    myTickets = await DBHelper.getTickets();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _header(),
          const SizedBox(height: 16),

          if (myTickets.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 40),
                child: Text("No tickets available"),
              ),
            ),

          ...myTickets.map((t) => _ticketCard(t)).toList(),
        ],
      ),
    );
  }

  /* ================= HEADER ================= */
  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff4A6CF7), Color(0xff9333EA)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: const Text(
        "My Tickets",
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /* ================= CARD ================= */
  Widget _ticketCard(Ticket t) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text("${t.date} • ${t.location}"),
            const SizedBox(height: 6),
            Text("Name: ${t.name}"),
            Text("Seat: ${t.seat} | Qty: ${t.qty}"),
            const SizedBox(height: 14),

            _priceRow("Ticket Price", t.subtotal),
            _priceRow("Service Fee", t.serviceFee),
            const Divider(),
            _priceRow("Total", t.totalPrice, isTotal: true),

            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _actionBtn(Icons.edit, Colors.blue, () => _editTicket(t)),
                const SizedBox(width: 8),
                _actionBtn(Icons.delete, Colors.red, () => _deleteTicket(t)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceRow(String label, int value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            "Rp $value",
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
    );
  }

  /* ================= EDIT ================= */
  void _editTicket(Ticket t) {
    String seat = t.seat;
    int qty = t.qty;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Ticket"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButton<String>(
              value: seat,
              items: ["A1", "A2", "B1", "B2", "C1"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text("Seat $e"),
                      ))
                  .toList(),
              onChanged: (v) => seat = v!,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => qty > 1 ? qty-- : null,
                  icon: const Icon(Icons.remove),
                ),
                Text(qty.toString()),
                IconButton(
                  onPressed: () => qty++,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              t.seat = seat;
              t.qty = qty;

              await DBHelper.updateTicket(t);
              await _loadTickets();

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  /* ================= DELETE ================= */
  void _deleteTicket(Ticket t) async {
    await DBHelper.deleteTicket(t.id);
    await _loadTickets();
  }
}
