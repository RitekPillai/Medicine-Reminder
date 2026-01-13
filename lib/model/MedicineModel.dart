class Medicinemodel {
  final int? id;
  final String name;
  final String dosage;
  final String unit;
  final String mealTime;
  final String scheduledTime;
  final String imagePath;
  final bool isCompleted;

  Medicinemodel({
    this.id,
    required this.name,
    required this.dosage,
    required this.unit,
    required this.mealTime,
    required this.scheduledTime,
    required this.imagePath,
    required this.isCompleted,
  });

  factory Medicinemodel.fromJson(Map<String, dynamic> json) {
    return Medicinemodel(
      id: json['id'],
      name: json['name'],
      dosage: json['dosage'],
      unit: json['unit'],
      mealTime: json['mealTime'],
      scheduledTime: json['scheduledTime'],
      imagePath: json['imagePath'],
      isCompleted: json['isCompleted'] == 1,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'unit': unit,
      'mealTime': mealTime,
      'scheduledTime': scheduledTime,
      'imagePath': imagePath,
      'isCompleted': isCompleted,
    };
  }
}
