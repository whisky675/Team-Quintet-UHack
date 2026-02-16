import 'package:flutter/material.dart';
import 'package:sih_2k25/splashscreen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:sih_2k25/mainscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('hi')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      home: MainScreen(
  token: "dummytoken",
  userName: "DemoUser",
),

    );
  }
}
class TrialHomePage extends StatelessWidget {
  const TrialHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SIH Trial Version")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TrialGameScreen(),
              ),
            );
          },
          child: const Text("Start Trial Game"),
        ),
      ),
    );
  }
}

class TrialGameScreen extends StatelessWidget {
  const TrialGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "This is the trial game screen",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

