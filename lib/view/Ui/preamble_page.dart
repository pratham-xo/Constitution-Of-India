import 'package:constitution_of_india/controller/preamble.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:share_plus/share_plus.dart';

class PreamblePage extends StatefulWidget {
  const PreamblePage({super.key});

  @override
  State<PreamblePage> createState() => _PreamblePageState();
}

class _PreamblePageState extends State<PreamblePage> {
  final cntrl = Get.put(PreambleController());
  @override
  void initState() {
    cntrl.fetchPreamble();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text('Preamble'),backgroundColor: Theme.of(context).colorScheme.surface,),
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Image.asset(
              'assets/images/flag image.png',
              fit: BoxFit.fill,
            ),
          ),
          Divider(),
           Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                    Text('Preamble',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Theme.of(context).textTheme.bodySmall!.color),),
          SizedBox(height: 4,),
          Text('Constitution of India',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 16,color: Theme.of(context).textTheme.bodySmall!.color),),
                ],
              ),
              IconButton(onPressed: () {
                //  final item = cntrl.preambleList;
                  
                //       final text = item.title ?? '';
                //       final description = item.description ?? '';
                  
                //       final textShared = "$text/n/n$description";
                     
                //       Share.share(textShared);
              }, icon: Icon(Icons.share))
            ],
           ),
          Divider(),
          Obx(() {
            if (cntrl.preambleList.isEmpty) {
              return Center(child: CircularProgressIndicator());
            }
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ListView.builder(
                  itemCount: cntrl.preambleList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(cntrl.preambleList[index].description ?? '',textAlign: TextAlign.justify,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Theme.of(context).textTheme.bodySmall!.color),),
                    );
                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
