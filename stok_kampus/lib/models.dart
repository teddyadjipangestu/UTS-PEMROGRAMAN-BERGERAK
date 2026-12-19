enum Role {
  admin('Admin', 'admin', 'admin123'),
  user('User', 'user', 'user123');

  const Role(this.label, this.username, this.password);

  final String label;
  final String username;
  final String password;
}

class StockItem {
  StockItem(this.name, this.category, this.quantity);

  final String name;
  final String category;
  int quantity;
}

class Inventory {
  final items = [
    StockItem('Proyektor', 'Peralatan kelas', 4),
    StockItem('Kabel HDMI', 'Aksesori', 9),
    StockItem('Papan tulis portabel', 'Peralatan kelas', 2),
    StockItem('Mikrofon nirkabel', 'Peralatan audio', 6),
  ];
}
