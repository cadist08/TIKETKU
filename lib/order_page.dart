import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'ticket_model.dart';
import 'db_helper.dart';

class OrderPage extends StatefulWidget {
  final String title;
  final String date;
  final String location;
  final int price;

  const OrderPage({
    super.key,
    required this.title,
    required this.date,
    required this.location,
    required this.price,
  });

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  String seat = "A1";
  int qty = 1;
  final int serviceFee = 10000;

  int get totalPrice => (widget.price * qty) + serviceFee;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _header(context),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ticketInfo(),
                const SizedBox(height: 24),

                _sectionTitle("Personal Information"),
                const SizedBox(height: 12),
                _inputField("Full Name", Icons.person, nameController),
                _inputField("Email Address", Icons.email, emailController),
                _inputField("Phone Number", Icons.phone, phoneController),

                const SizedBox(height: 24),
                _sectionTitle("Order Details"),
                const SizedBox(height: 12),
                _seatDropdown(),
                const SizedBox(height: 16),
                _qtySelector(),

                const SizedBox(height: 24),
                _priceSummary(),
                const SizedBox(height: 32),
                _confirmButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /* ================= HEADER ================= */
  Widget _header(BuildContext context) {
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
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          const SizedBox(width: 8),
          const Text(
            "Order Ticket",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /* ================= TICKET INFO ================= */
  Widget _ticketInfo() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _infoRow(Icons.calendar_today, widget.date),
            _infoRow(Icons.location_on, widget.location),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 6),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  /* ================= FORM ================= */
  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _inputField(
      String hint, IconData icon, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  /* ================= SEAT ================= */
  Widget _seatDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: seat,
          isExpanded: true,
          items: ["A1", "A2", "B1", "B2", "C1"]
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text("Seat $e"),
                  ))
              .toList(),
          onChanged: (v) => setState(() => seat = v!),
        ),
      ),
    );
  }

  /* ================= QTY ================= */
  Widget _qtySelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Quantity",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Row(
          children: [
            _qtyButton(Icons.remove, () {
              if (qty > 1) setState(() => qty--);
            }),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                qty.toString(),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            _qtyButton(Icons.add, () => setState(() => qty++)),
          ],
        ),
      ],
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon),
      ),
    );
  }

  /* ================= PRICE ================= */
  Widget _priceSummary() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _priceRow("Ticket Price", widget.price * qty),
            _priceRow("Service Fee", serviceFee),
            const Divider(),
            _priceRow("Total", totalPrice, isTotal: true),
          ],
        ),
      ),
    );
  }

  Widget _priceRow(String label, int value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          "Rp $value",
          style: TextStyle(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  /* ================= CONFIRM BUTTON ================= */
  Widget _confirmButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff4A6CF7),
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () async {
          if (nameController.text.isEmpty ||
              emailController.text.isEmpty ||
              phoneController.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Please complete all personal information"),
              ),
            );
            return;
          }

          final ticket = Ticket(
            id: DateTime.now().toString(),
            name: nameController.text,
            title: widget.title,
            date: widget.date,
            location: widget.location,
            seat: seat,
            price: widget.price,
            qty: qty,
            serviceFee: serviceFee,
          );

          await DBHelper.insertTicket(ticket);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Order successfully created")),
          );

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const Dashboard()),
            (route) => false,
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "CONFIRM ORDER",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Total Payment : Rp $totalPrice",
              style: const TextStyle(
                fontSize: 13,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
