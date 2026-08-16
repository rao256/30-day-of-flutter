import 'package:flutter/foundation.dart';
import 'dart:convert';

class CatalogModel {
  static List<Item> items = [];
}

final ValueNotifier<List<Item>> favoriteItems = ValueNotifier<List<Item>>([]);

void toggleFavorite(Item item) {
  final updated = List<Item>.from(favoriteItems.value);
  if (updated.contains(item)) {
    updated.remove(item);
  } else {
    updated.add(item);
  }
  favoriteItems.value = updated;
}

final ValueNotifier<List<Item>> cartItems = ValueNotifier<List<Item>>([]);

void addToCart(Item item) {
  final updated = List<Item>.from(cartItems.value);
  updated.add(item);
  cartItems.value = updated;
}

void removeFromCart(Item item) {
  final updated = List<Item>.from(cartItems.value);
  updated.remove(item);
  cartItems.value = updated;
}

class CartEntry {
  final Item item;
  final int quantity;
  CartEntry(this.item, this.quantity);
}

List<CartEntry> groupedCartItems() {
  final Map<String, CartEntry> map = {};
  for (var item in cartItems.value) {
    if (map.containsKey(item.id)) {
      map[item.id] = CartEntry(item, map[item.id]!.quantity + 1);
    } else {
      map[item.id] = CartEntry(item, 1);
    }
  }
  return map.values.toList();
}

void increaseCartQuantity(Item item) => addToCart(item);

void decreaseCartQuantity(Item item) {
  final updated = List<Item>.from(cartItems.value);
  final idx = updated.indexWhere((i) => i.id == item.id);
  if (idx != -1) {
    updated.removeAt(idx);
    cartItems.value = updated;
  }
}

void removeAllFromCart(Item item) {
  final updated = List<Item>.from(cartItems.value)
    ..removeWhere((i) => i.id == item.id);
  cartItems.value = updated;
}

double get cartTotalPrice {
  double total = 0;
  for (var item in cartItems.value) {
    total += item.price.toDouble();
  }
  return total;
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

  Item copyWith({
    String? id,
    String? name,
    String? desc,
    num? price,
    String? color,
    String? image,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      desc: desc ?? this.desc,
      price: price ?? this.price,
      color: color ?? this.color,
      image: image ?? this.image,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'desc': desc,
      'price': price,
      'color': color,
      'image': image,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: (map['id'] ?? '').toString(),
      name: map['name'] ?? '',
      desc: map['desc'] ?? '',
      price: map['price'] ?? 0,
      color: map['color'] ?? '',
      image: map['image'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Item.fromJson(String source) => Item.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Item(id: $id, name: $name, desc: $desc, price: $price, color: $color, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Item &&
        other.id == id &&
        other.name == name &&
        other.desc == desc &&
        other.price == price &&
        other.color == color &&
        other.image == image;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        desc.hashCode ^
        price.hashCode ^
        color.hashCode ^
        image.hashCode;
  }
}
