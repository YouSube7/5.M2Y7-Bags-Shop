import 'package:flutter/material.dart';

class Product {
  final String description , image , title;
  final int price , id , size;
  final Color color;
  Product({
    required this.color,
    required this.image,
    required this.description,
    required this.id,
    required this.size,
    required this.price,
    required this.title,
});
}

List <Product> product = [
  Product(
    image: 'assets/1.png',
    description: 'This stylish and durable backpack is designed for everyday use, whether you\'re heading to school, work, or a weekend adventure',
    id: 1,
    size: 27,
    price: 127,
    title: 'Backpack',
    color: Colors.blueAccent,
  ),
  Product(
    image: 'assets/2.png',
    description: 'This compact and stylish men’s leather pouch is perfect for carrying your essentials with ease and security',
    id: 2,
    size: 22,
    price: 77,
    title: 'Messenger bag',
    color: Colors.black54,
  ),
  Product(
    image: 'assets/3.png',
    description: 'This versatile shoulder bag is designed for everyday use, combining style, comfort, and practicality',
    id: 3,
    size: 15,
    price: 55,
    title: 'Shoulder bag',
    color: Colors.brown,
  ),
  Product(
    image: 'assets/4.png',
    description: 'This sleek and compact waist bag (fanny pack) is perfect for carrying your daily essentials while keeping your hands free',
    id: 4,
    size: 17,
    price: 100,
    title: 'Fanny pack',
    color: Colors.yellow,
  ),
  Product(
    image: 'assets/5.png',
    description: 'This lightweight and compact crossbody sling bag is perfect for active lifestyles',
    id: 5,
    size: 33,
    price: 155,
    title: 'Crossbody sling bag',
    color: Colors.grey,
  )
];