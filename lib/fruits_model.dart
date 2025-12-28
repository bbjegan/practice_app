import 'package:flutter/material.dart';

class FruitsModel {
  String name;
  Color color;

  FruitsModel(this.name,this.color);

  static List<FruitsModel> getFruits()
  {
    List<FruitsModel> fruits = [];

    fruits.add(FruitsModel("Apple", Colors.red));
    fruits.add(FruitsModel("Banana", Colors.yellow));
    fruits.add(FruitsModel("Orange", Colors.orange));
    fruits.add(FruitsModel("Guava", Colors.green));
    return fruits;
  }
}