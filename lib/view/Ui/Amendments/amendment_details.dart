import 'package:constitution_of_india/controller/amendments.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class AmendmentDetails extends StatelessWidget {
  final String description;
  final int index;
  AmendmentDetails({super.key, required this.description, required this.index});

  final cntrl = Get.find<AmendmentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AmendMents')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Image.asset(
                  'assets/images/Red-Fort-Old-Delhi-India.png',
                ),
              ),
              Divider(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    cntrl.amendmentsList[index].title ?? '',
                    style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Theme.of(context).textTheme.bodySmall!.color),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          final item = cntrl.amendmentsList[index];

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
                ],
              ),
              Divider(),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  textAlign: TextAlign.justify,
                  description,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.bodySmall?.color,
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
