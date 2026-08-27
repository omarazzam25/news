import 'package:flutter/material.dart';
import 'package:news_app_cycle19_sun/modules/home/pages/widgets/article_card_item.dart';

import '../../../models/article_model.dart';

class SearchView extends StatefulWidget {
  final List<ArticleModel> articles;
  const SearchView({super.key, required this.articles});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredArticles = widget.articles.where((article) {
      return article.title.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search by title...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),

          Expanded(
            child: filteredArticles.isEmpty
                ? const Center(
              child: Text('No articles found'),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredArticles.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ArticleCardItem(
                    articleModel: filteredArticles[index],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
