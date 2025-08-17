import 'package:constitution_of_india/controller/thememode.dart';
import 'package:constitution_of_india/view/Ui/Amendments/Amendments_page.dart';
import 'package:constitution_of_india/view/Ui/Case%20Studies/cases_list.dart';
import 'package:constitution_of_india/view/Ui/News%20Articles/news_articleslist.dart';
import 'package:constitution_of_india/view/Ui/favorites.dart';
import 'package:constitution_of_india/view/Ui/notes.dart';
import 'package:constitution_of_india/view/Ui/parts.dart';
import 'package:constitution_of_india/view/Ui/preamble_page.dart';
import 'package:constitution_of_india/view/Ui/schedules/schedules_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    double rating = 3.0;
    final themecntrl = Get.find<ThemeModeController>();
    final List<String> titles = [
      'Preamble',
      'Schedules',
      'Amendments',
      'News Articles',
      'Case Studies',
    ];
    final List<Widget> pages = [
      PreamblePage(),
      SchedulesPage(),
      AmendmentsPage(),
      NewsArticleslist(),
      CasesList(),
    ];
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        child: Column(
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              padding: EdgeInsetsGeometry.zero,
              child: Image.asset(
                'assets/images/flag image.png',
                fit: BoxFit.cover,
                width: double.infinity,
                
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.to(() => Notes());
              },
              child: ListTile(
                title: Text('Notes'),
                trailing: Icon(Icons.note_add_sharp),
              ),
            ),
            ListTile(
              title: Text('Dark Mode'),
              trailing: Obx(
                () => Switch.adaptive(
                  value: themecntrl.isDarkMode,
                  onChanged: (value) => themecntrl.switchTheme(value),
                ),
              ),
            ),
            
            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Center(child: Text('Rate Us')),
                      actions: [
                        Align(
                          alignment: Alignment.center,
                          child: RatingBar.builder(
                            initialRating: rating,
                            allowHalfRating: true,
                            minRating: 0,
                            itemCount: 5,
                            itemBuilder: (context, _) {
                              return Icon(Icons.favorite, color: Colors.red);
                            },
                            onRatingUpdate: (value) {
                              rating = value;
                              setState(() {
                                
                              });
                            },
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: ListTile(
                title: Text('Rate Us'),
                trailing: Icon(Icons.favorite),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text('Constitution of india')),
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            child: Image.asset(
              'assets/images/background@3x.png',
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: Image.asset('assets/images/parliament image.png'),
          ),

          Positioned.fill(
            top: height * 0.25,
            right: 0,
            left: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(5, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(() => pages[index]);
                    },
                    child: Stack(
                      children: [
                        Center(
                          child: Image.asset(
                            'assets/images/preamble input box.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              titles[index],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Theme.of(context).textTheme.bodyMedium!.color
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
