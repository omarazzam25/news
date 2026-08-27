import 'package:flutter/material.dart';
import 'package:news_app_cycle19_sun/modules/home/pages/article_details.dart';
import 'package:news_app_cycle19_sun/modules/home/pages/home_view.dart';
import 'package:news_app_cycle19_sun/modules/home/pages/search_view.dart';

import '../../models/article_model.dart';
import '../../modules/splash/presentation/pages/splash_page.dart';
import 'app_routes.dart';

class AppRouter {
  const AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.initial:
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case AppRoutes.home:

        return MaterialPageRoute(builder: (_) =>  HomeView());
      case AppRoutes.articleDetails:
         final articleModel = settings.arguments as ArticleModel;
        return MaterialPageRoute(builder: (_) => ArticleDetails(articleModel: articleModel, ));

      case AppRoutes.search:
        final articles =
            (settings.arguments as List<ArticleModel>?) ?? [];
        return MaterialPageRoute(builder: (_) =>  SearchView(articles: articles,));


      default:
        return MaterialPageRoute(builder: (_) => const Scaffold());
    }
  }
}
