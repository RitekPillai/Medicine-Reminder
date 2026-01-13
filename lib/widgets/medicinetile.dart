import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show ReadContext;
import 'package:medicalreminderapp/model_view/bloc/medicine_bloc.dart';
import 'package:path/path.dart';

Widget medicineTile(
  String icon,
  String medicineName,
  String dose,
  String whenToEat,
  bool value,

  void Function(bool?)? onPressed,
  String timer,
  String unit,
  BuildContext context,
  int id,
) {
  Color greyTextColor = Color(0xffb3b6c2);
  Color completedContatinerColor = Color(0xfff4f7f8);
  Color darkTeal = Color(0xff005047);
  return GestureDetector(
    onDoubleTap: () => context.read<MedicineBloc>().add(DeleteRecord(id)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20),
          child: Column(
            children: [
              Text(
                timer,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: darkTeal,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.black,
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                ),
              ),
            ],
          ),
        ),
        Center(
          child: Container(
            height: 100,
            width: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: value ? completedContatinerColor : Colors.white,
              border: Border.all(color: Colors.grey.shade400, width: 0.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                value
                    ? Icon(Icons.done, size: 30, color: Colors.grey)
                    : Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xffe6fffb),
                        ),
                        child: Image.asset(icon, color: darkTeal),
                      ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicineName,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: value ? greyTextColor : Colors.black,
                          decoration: value
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      Text(
                        "$dose$unit •$whenToEat",

                        style: TextStyle(fontSize: 16, color: greyTextColor),
                      ),
                    ],
                  ),
                ),
                Checkbox(
                  value: value,
                  onChanged: onPressed,
                  shape: CircleBorder(),

                  side: BorderSide(color: greyTextColor),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
