import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/colors_Managers/colors_Managers.dart';
import 'package:news_app/feature/home/category_item.dart';
import 'package:news_app/feature/home/category_view/categories_view.dart';
import 'package:news_app/feature/home/source_view/source_view.dart';
import 'package:news_app/models/category_model.dart';

import 'home_drawer/home_drawer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Widget homeView = CategoriesView(
    onCategoryItemClicked: onCategoryItemClicked,
  );
  String title = "Home";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      drawer: HomeDrawer(goToHome: gotToHome),
      body: homeView,
    );
  }

  void gotToHome() {
    homeView = CategoriesView(onCategoryItemClicked: onCategoryItemClicked);
    Navigator.pop(context);
    setState(() {});
  }

  void onCategoryItemClicked(CategoryModel selectedCategory) {
    homeView = SourceView(category: selectedCategory);
    title = selectedCategory.title;
    setState(() {});
  }
}
