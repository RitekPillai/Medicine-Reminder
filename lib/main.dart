import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicalreminderapp/model_view/bloc/medicine_bloc.dart';
import 'package:medicalreminderapp/model_view/service/databaseService.dart';
import 'package:medicalreminderapp/model_view/service/notificationService.dart';
import 'package:medicalreminderapp/view/homePage.dart';
import 'package:timezone/data/latest.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MedicineBloc(Databaseservice.instance)..add(FetchRecords()),
      child: MaterialApp(
        title: 'Medicine Reminder',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,

          primaryColor: Color(0xFF008080),

          colorScheme: .fromSeed(
            primary: Color(0xFF008080),
            seedColor: Color(0xFF008080),
            secondary: Colors.orange,
          ),
        ),
        home: Homepage(),
      ),
    );
  }
}
