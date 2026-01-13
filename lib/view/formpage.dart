import 'package:day_night_time_picker/lib/daynight_timepicker.dart';
import 'package:day_night_time_picker/lib/state/time.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicalreminderapp/model/MedicineModel.dart';
import 'package:medicalreminderapp/model_view/bloc/medicine_bloc.dart';
import 'package:medicalreminderapp/widgets/customTextFiled.dart';

class Formpage extends StatefulWidget {
  const Formpage({super.key});

  @override
  State<Formpage> createState() => _FormpageState();
}

class _FormpageState extends State<Formpage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController dosageController = TextEditingController();

  String selectedUnit = "Pills";
  Set<String> mealSelected = {'Before Meal'};
  Time _selectedTime = Time(hour: 10, minute: 30, second: 0);

  String selectedImagePath = "assets/images/phil.png";

  @override
  void dispose() {
    nameController.dispose();
    dosageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> items = ["Pills", "ml", "mg", "Drops"];
    List<String> mealTiming = ["Before Meal", "With Meal", "After Meal"];
    final _formkey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Medicine", style: TextStyle(color: Colors.teal)),
      ),
      body: Form(
        key: _formkey,
        child: SingleChildScrollView(
          child: BlocListener<MedicineBloc, MedicineState>(
            listener: (context, state) {
              if (state is Failed) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
              if (state is Success) {
                Navigator.pop(context);
              }
            },
            child: Column(
              children: [
                customTextField("Medicine Name", 50, 350, nameController, (
                  value,
                ) {
                  if (value == null || value.isEmpty) return "Cannot be empty";
                  return null;
                }, "Enter Medicine Name"),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: customTextField(
                          "Dosage",
                          60,
                          100,
                          dosageController,
                          (value) {},
                          "eg. 10",
                          TextInputType.number,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedUnit,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.teal),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.teal),
                            ),
                          ),
                          items: items
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (value) =>
                              setState(() => selectedUnit = value!),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SegmentedButton<String>(
                  segments: mealTiming
                      .map(
                        (e) => ButtonSegment<String>(value: e, label: Text(e)),
                      )
                      .toList(),
                  selected: mealSelected,
                  onSelectionChanged: (value) =>
                      setState(() => mealSelected = value),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      showPicker(
                        context: context,
                        value: _selectedTime,
                        onChange: (newTime) =>
                            setState(() => _selectedTime = newTime),
                      ),
                    );
                  },
                  child: Text("Time: ${_selectedTime.format(context)}"),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Icons & Shape",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconTile(
                      "assets/images/phil.png",
                      () {
                        setState(
                          () => selectedImagePath = "assets/images/phil.png",
                        );
                      },
                      selectedImagePath == "assets/images/phil.png",
                    ),
                    IconTile(
                      "assets/images/syrup.png",
                      () {
                        setState(
                          () => selectedImagePath = "assets/images/syrup.png",
                        );
                      },
                      selectedImagePath == "assets/images/syrup.png",
                    ),
                    IconTile(
                      "assets/images/injection.png",
                      () {
                        setState(
                          () =>
                              selectedImagePath = "assets/images/injection.png",
                        );
                      },
                      selectedImagePath == "assets/images/injection.png",
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        Medicinemodel medicinemodel = Medicinemodel(
                          name: nameController.text,
                          dosage: dosageController.text,
                          unit: selectedUnit,
                          mealTime: mealSelected.first,
                          scheduledTime:
                              "${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}",
                          imagePath: selectedImagePath,
                          isCompleted: false,
                        );

                        debugPrint(dosageController.text);
                        debugPrint(nameController.text);
                        context.read<MedicineBloc>().add(
                          CreateRecord(medicineModel: medicinemodel),
                        );
                      }
                    },
                    child: Text(
                      "SAVE REMINDER",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget IconTile(String imagePath, VoidCallback onpressed, bool isSelected) {
  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: GestureDetector(
      onTap: onpressed,
      child: Container(
        width: 70,
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.teal),
          borderRadius: BorderRadius.circular(10),
          color: isSelected ? Color(0xffe6fffb) : Colors.white,
        ),
        child: SizedBox(
          height: 20,
          width: 30,
          child: Image.asset(
            imagePath,
            color: Colors.teal,
            height: 30,
            width: 30,
            fit: BoxFit.scaleDown,
          ),
        ),
      ),
    ),
  );
}
