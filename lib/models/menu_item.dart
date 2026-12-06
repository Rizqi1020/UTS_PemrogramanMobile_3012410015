enum MenuIllustrationType { baksoUrat, sotoBetawi, esKelapaMuda }

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.subtitle,
    required this.illustrationType,
  });

  final String id;
  final String name;
  final int price;
  final double rating;
  final String subtitle;
  final MenuIllustrationType illustrationType;

  String get formattedPrice => 'Rp. $price';
}

class CartItem {
  CartItem({required this.item, this.quantity = 1});

  final MenuItem item;
  int quantity;

  int get subtotal => item.price * quantity;
}

const List<MenuItem> warungMenuItems = [
  MenuItem(
    id: 'bakso_urat',
    name: 'Bakso Urat',
    price: 18000,
    rating: 4.8,
    subtitle: 'Menu Favorit',
    illustrationType: MenuIllustrationType.baksoUrat,
  ),
  MenuItem(
    id: 'soto_betawi',
    name: 'Soto Betawi',
    price: 22000,
    rating: 4.8,
    subtitle: 'Specialist cooking',
    illustrationType: MenuIllustrationType.sotoBetawi,
  ),
  MenuItem(
    id: 'es_kelapa_muda',
    name: 'Es Kelapa Muda',
    price: 8000,
    rating: 4.8,
    subtitle: 'Segar & alami',
    illustrationType: MenuIllustrationType.esKelapaMuda,
  ),
];
