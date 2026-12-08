// import 'package:flutter/cupertino.dart';



import 'package:kasirku/models/cart_item_model.dart';

class ProductModel {
  new({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.unit,
    this.qty = 0, required int width, required int height, 
     
  });

  final String id;
  final String image;
  final String name;
  final double price;
  final String unit;
  double qty;

   CartItemModel toCart() {
    return CartItemModel(
      id: id,
      image: image,
      name: name,
      price: price,
      unit: unit,
      qty: 1,
    );
    }
}
