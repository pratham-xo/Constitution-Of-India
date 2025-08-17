import 'package:constitution_of_india/controller/schedule.dart';
import 'package:constitution_of_india/controller/thememode.dart';
import 'package:constitution_of_india/model/notes_model.dart';
import 'package:constitution_of_india/model/schedule_model.dart';
import 'package:constitution_of_india/themes/dark_theme.dart';
import 'package:constitution_of_india/themes/light_theme.dart';
import 'package:constitution_of_india/view/Ui/dashboard.dart';
import 'package:constitution_of_india/view/Ui/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);
  Hive.registerAdapter(NotesModelAdapter());
  await Hive.openBox<NotesModel>('notes');
  Hive.registerAdapter(ScheduleAdapter());
  await Hive.openBox<Schedule>('bookmarks');
  Get.put(ScheduleController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeCntrl = Get.put(ThemeModeController());
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: lightTheme,
        darkTheme: darkThemeMode,
        themeMode: themeCntrl.themeMode.value,
        home: SplashScreen(),
      ),
    );
  }
}
