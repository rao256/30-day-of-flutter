class CatalogModel {
  static final products = [
    Item(
      id: "Codepur001",
      name: "iPhone 12 Pro",
      desc: "Apple iPhone 12th generation",
      price: 999,
      color: "#33505a",
      image: "https://picsum.photos/id/160/800/800",
    ),
    Item(
      id: "Codepur002",
      name: "MacBook Air M1",
      desc: "Apple M1 chip with 8-core CPU and 7-core GPU",
      price: 899,
      color: "#e0e2e1",
      image: "https://picsum.photos/id/0/800/800",
    ),
    Item(
      id: "Codepur003",
      name: "PlayStation 5",
      desc: "Sony Next-gen console with 4K UHD graphics",
      price: 499,
      color: "#ffffff",
      image: "https://picsum.photos/id/96/800/800",
    ),
    Item(
      id: "Codepur004",
      name: "AirPods Pro",
      desc: "Active Noise Cancellation for immersive sound",
      price: 249,
      color: "#f5f5f7",
      image: "https://picsum.photos/id/211/800/800",
    ),
    Item(
      id: "Codepur005",
      name: "Apple Watch S7",
      desc: "Always-on Retina display with ECG app",
      price: 399,
      color: "#1d1d1f",
      image: "https://picsum.photos/id/175/800/800",
    ),
    Item(
      id: "Codepur006",
      name: "Sony WH-1000XM4",
      desc: "Wireless Noise Canceling Overhead Headphones",
      price: 348,
      color: "#000000",
      image: "https://picsum.photos/id/48/800/800",
    ),
    Item(
      id: "Codepur007",
      name: "iPad Air",
      desc: "Stunning 10.9-inch Liquid Retina display",
      price: 599,
      color: "#82a1b1",
      image: "https://picsum.photos/id/367/800/800",
    ),
    Item(
      id: "Codepur008",
      name: "Samsung S21 Ultra",
      desc: "108MP pro-grade camera and 8K video",
      price: 1199,
      color: "#1f1f1f",
      image: "https://picsum.photos/id/815/800/800",
    ),
    Item(
      id: "Codepur009",
      name: "Xbox Series X",
      desc: "The fastest, most powerful Xbox ever",
      price: 499,
      color: "#101010",
      image: "https://picsum.photos/id/1010/800/800",
    ),
    Item(
      id: "Codepur010",
      name: "Logitech MX Master 3",
      desc: "Advanced Wireless Mouse for Mac and PC",
      price: 99,
      color: "#2b2b2b",
      image: "https://picsum.photos/id/250/800/800",
    ),
  ];
}

class Item {
  final String id;
  final String name;
  final String desc;
  final num price;
  final String color;
  final String image;

  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.image,
  });
}
