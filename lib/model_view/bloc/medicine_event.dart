part of 'medicine_bloc.dart';

@immutable
sealed class MedicineEvent {}

class CreateRecord extends MedicineEvent {
  final Medicinemodel medicineModel;

  CreateRecord({required this.medicineModel});
}

class FetchRecords extends MedicineEvent {}

class UpdateRecords extends MedicineEvent {
  final int id;
  final bool isCompleted;

  UpdateRecords({required this.id, required this.isCompleted});
}

class DeleteRecord extends MedicineEvent {
  final int id;
  DeleteRecord(this.id);
}
