import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app_cycle19_sun/models/article_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetails extends StatelessWidget {
  const ArticleDetails({super.key, required this.articleModel});

  final ArticleModel articleModel;

  @override
  Widget build(BuildContext context) {
    final them = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(articleModel.author),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Text(articleModel.title ,style: them.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700,fontSize: 24),),
            Text(articleModel.description ,style: them.textTheme.bodyMedium),
            Text('By ${articleModel.author}',style: them.textTheme.bodyMedium),
            Text(DateFormat().format(DateTime.parse(articleModel.publishedAt)) ,style: them.textTheme.bodyMedium),
            CachedNetworkImage(
                imageUrl: articleModel.urlToImage,
            ),
            Divider(),
            Text(articleModel.description ,style: them.textTheme.bodyMedium),
            SizedBox(height: 10,),
            TextButton(
                onPressed: (){

                  launchUrl(Uri.parse(articleModel.url));

                },
                child: Text('Read More', style:them.textTheme.titleMedium?.copyWith(color: Colors.blue), ) )


          ],
        ),
      ),

    );
  }
}
