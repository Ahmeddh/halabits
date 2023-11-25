import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:halabits/app/bootstrapper.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Bootstrapper.initialize();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) async {
    runApp(Halabits());
  });
}

class Halabits extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      //translations: Translate(),
      locale: const Locale("en", "US"),
      title: "Application",
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    );
  }
}
