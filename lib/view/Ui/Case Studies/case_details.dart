import 'package:constitution_of_india/controller/case_studies.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:share_plus/share_plus.dart';

class CaseDetails extends StatelessWidget {
  final String description;
  final int index;
  const CaseDetails({
    super.key,
    required this.description,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final cntrl = Get.find<CaseStudiesController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Case Studies'),
        actions: [
          IconButton(
            onPressed: () {
              final item = cntrl.caseStudiesList[index];

              final text = item.title ?? '';
              final description = item.smallDescription ?? '';

              final textShared = "$text/n/n$description";
              // ignore: deprecated_member_use
              Share.share(textShared);
            },
            icon: Icon(Icons.share),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              Divider(),

              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  textAlign: TextAlign.justify,
                  description,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.bodySmall!.color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
