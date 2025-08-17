import 'package:constitution_of_india/controller/news_articles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:share_plus/share_plus.dart';

class NewsDetails extends StatelessWidget {
  final String description;
  final int index;
  const NewsDetails({super.key,required this.description,required this.index});

  @override
  Widget build(BuildContext context) {
    final cntrl = Get.find<NewsArticlesController>();
    return Scaffold(
      appBar: AppBar(title: Text('News'),actions: [
        IconButton(onPressed: () {
           final item = cntrl.articlesList[index];
                  
                      final text = item.title ?? '';
                      final description = item.smallDescription ?? '';
                  
                      final textShared = "$text/n/n$description";
                      // ignore: deprecated_member_use
                      Share.share(textShared);
        }, icon: Icon(Icons.share))
      ],),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(cntrl.articlesList[index].title??'',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Theme.of(context).textTheme.bodySmall!.color),),
                    Text(cntrl.articlesList[index].date??'',style: TextStyle(fontSize: 16,color: Theme.of(context).textTheme.bodySmall!.color),)
                  ],
                ),
              ),
              Divider(),
              
              Text(
                textAlign: TextAlign.justify,
                description,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
