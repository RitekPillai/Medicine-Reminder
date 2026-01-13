import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:medicalreminderapp/model_view/bloc/medicine_bloc.dart';
import 'package:medicalreminderapp/model_view/service/notificationService.dart';
import 'package:medicalreminderapp/view/formpage.dart';
import 'package:medicalreminderapp/widgets/medicinetile.dart';
import 'package:path/path.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  DateTime selectedDate = DateTime.now();
  bool isCompleted = false;

  @override
  Widget build(BuildContext context) {
    DateTime currentDay = DateTime.now();
    String timer = DateFormat("HH:MM").format(currentDay);

    String todaysDay = DateFormat('EEEE').format(currentDay);
    String currentMonth = DateFormat('MMM D').format(currentDay);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Formpage()),
          );
        },
        backgroundColor: Colors.orange,
        child: Icon(Icons.add, size: 30, color: Colors.white),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 10),
              child: Text(
                "$todaysDay,$currentMonth",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text(
                "Daily Meds",
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 25),
              ),
            ),
            EasyDateTimeLinePicker(
              itemExtent: 64,
              daySeparatorPadding: 10,

              timelineOptions: TimelineOptions(height: 100),
              dayElementsOrder: [DayElement.bottom(), DayElement.middle()],
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 30)),
              focusedDate: selectedDate,

              onDateChange: (date) {
                setState(() {
                  selectedDate = date;
                });
              },
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 20),
              child: Text(
                "Todays Meds",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
            ),

            BlocBuilder<MedicineBloc, MedicineState>(
              builder: (context, state) {
                if (state is Loading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is Fetched) {
                  final medicineModelList = state.medicinemodel
                      .where((e) => !e.isCompleted)
                      .toList();

                  if (medicineModelList.isEmpty) {
                    return Center(child: Text("No medicines left for today"));
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: medicineModelList.length,
                    itemBuilder: (context, index) {
                      final medicineModel = medicineModelList[index];

                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: medicineTile(
                          medicineModel.imagePath,
                          medicineModel.name,
                          medicineModel.dosage,
                          medicineModel.mealTime,
                          medicineModel.isCompleted,
                          (value) {
                            context.read<MedicineBloc>().add(
                              UpdateRecords(
                                id: medicineModel.id!,
                                isCompleted: true,
                              ),
                            );
                          },
                          medicineModel.scheduledTime,
                          medicineModel.unit,
                          context,
                          medicineModel.id!,
                        ),
                      );
                    },
                  );
                }
                return SizedBox();
              },
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text(
                "Completed",
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 25),
              ),
            ),
            BlocBuilder<MedicineBloc, MedicineState>(
              builder: (context, state) {
                if (state is Loading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is Fetched) {
                  final completedList = state.medicinemodel
                      .where((medicine) => medicine.isCompleted)
                      .toList();
                  if (completedList.isEmpty) {
                    return Center(child: Text("Nothing"));
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    itemCount: completedList.length,
                    itemBuilder: (context, index) {
                      final record = completedList[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: medicineTile(
                          record.imagePath,
                          record.name,
                          record.dosage,
                          record.mealTime,
                          record.isCompleted,
                          (value) {
                            context.read<MedicineBloc>().add(
                              UpdateRecords(id: record.id!, isCompleted: false),
                            );
                          },
                          record.scheduledTime,
                          record.unit,
                          context,
                          record.id!,
                        ),
                      );
                    },
                  );
                }
                return SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
