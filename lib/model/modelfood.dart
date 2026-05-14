class food{
  final int id;
final String title;
final String description;
final double price;
final String category;
final String thumbnail;
  food({
    required this.id,
    required this.title,
required this.description,
required this.price,
required this.category,
required this.thumbnail,
  });

  factory food.fromJson(Map< String, dynamic> json){
return food(
id: json['id'],
title: json['title'],
description: json['description'],
price: json['price'],
category: json['category'],
thumbnail: json['thumbnail'],);
  }
}