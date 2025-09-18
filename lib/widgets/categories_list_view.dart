import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/category_item.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({
    super.key,
  });

  final List<CategoryModel> categories = const [
    CategoryModel(
      image: 'assets/business.jpg',
      categoryName: "business",
    ),
    CategoryModel(
      image: 'assets/entertaiment.avif',
      categoryName: "entertainment",
    ),
    CategoryModel(
      image: 'assets/health.avif',
      categoryName: "health",
    ),
    CategoryModel(
      image: 'assets/science.avif',
      categoryName: "science",
    ),
    CategoryModel(
      image: 'assets/sports.jpg',
      categoryName: "sports",
    ),
    CategoryModel(
      image: 'assets/technology.jpeg',
      categoryName: "technology",
    ),
    CategoryModel(
      image: 'assets/general.jpg',
      categoryName: "general",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {
          return CategoryItem(
            category: categories[index],
          );
        },
      ),
    );
  }
}
