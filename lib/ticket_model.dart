class Ticket {
  String id;
  String name;
  String title;
  String date;
  String location;
  String seat;
  int price;
  int qty;
  int serviceFee;
  bool active;

  Ticket({
    required this.id,
    required this.name,
    required this.title,
    required this.date,
    required this.location,
    required this.seat,
    required this.price,
    required this.qty,
    required this.serviceFee,
    this.active = true,
  });

  int get subtotal => price * qty;
  int get totalPrice => subtotal + serviceFee;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'title': title,
      'date': date,
      'location': location,
      'seat': seat,
      'price': price,
      'qty': qty,
      'serviceFee': serviceFee,
      'active': active ? 1 : 0,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id'],
      name: map['name'],
      title: map['title'],
      date: map['date'],
      location: map['location'],
      seat: map['seat'],
      price: map['price'],
      qty: map['qty'],
      serviceFee: map['serviceFee'],
      active: map['active'] == 1,
    );
  }
}
