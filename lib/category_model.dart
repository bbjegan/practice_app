import 'dart:ui';

import 'package:flutter/material.dart';

class CategoryModel {
  late String name;
  late Color boxColor;
  late String dropdownEntry;
  
  CategoryModel(this.name, this.boxColor);
  CategoryModel.dropdown(this.dropdownEntry);
  
  static List<CategoryModel> getCategories() {
    List<CategoryModel> categories = [];
    
    categories.add(CategoryModel("Salad", Colors.blue));
    categories.add(CategoryModel("Cake", Colors.pink));
    categories.add(CategoryModel("Coke", Colors.green));
    categories.add(CategoryModel("Chips", Colors.red));
    
    return categories;
  }

  static List<String> getdropdown() {
    List<String> dropdownitems = [];
    dropdownitems.add(CategoryModel.dropdown("One") as String);
    dropdownitems.add(CategoryModel.dropdown("Two") as String);
    dropdownitems.add(CategoryModel.dropdown("Three") as String);
    return dropdownitems;
  }
  
  
}