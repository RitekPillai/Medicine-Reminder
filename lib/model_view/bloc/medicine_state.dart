part of 'medicine_bloc.dart';

@immutable
sealed class MedicineState {}

final class MedicineInitial extends MedicineState {}

final class Fetched extends MedicineState {
  final List<Medicinemodel> medicinemodel;

  Fetched({required this.medicinemodel});
}

final class Success extends MedicineState {}

final class Loading extends MedicineState {}

final class Failed extends MedicineState {
  final String message;

  Failed({required this.message});
}
