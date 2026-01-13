import 'package:bloc/bloc.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';
import 'package:medicalreminderapp/model/MedicineModel.dart';
import 'package:medicalreminderapp/model_view/service/databaseService.dart';
import 'package:medicalreminderapp/model_view/service/notificationService.dart';
import 'package:meta/meta.dart';

part 'medicine_event.dart';
part 'medicine_state.dart';

class MedicineBloc extends Bloc<MedicineEvent, MedicineState> {
  final Databaseservice databaseservice;
  MedicineBloc(this.databaseservice) : super(MedicineInitial()) {
    on<CreateRecord>(_onCreateRecord);
    on<FetchRecords>(_onFetchRecords);
    on<UpdateRecords>(_onUpdateRecords);
    on<DeleteRecord>(_onDeleteRecord);
  }
  void _onCreateRecord(CreateRecord event, Emitter emit) async {
    emit(Loading());
    try {
      Map<String, dynamic> payload = event.medicineModel.toJson();
      int newId = await databaseservice.insertMedication(payload);

      await NotificationService.setNotification(
        newId,
        event.medicineModel.name,
        event.medicineModel.scheduledTime,
      );

      emit(Success());
      add(FetchRecords());
    } catch (e) {
      emit(Failed(message: e.toString()));
    }
  }

  void _onFetchRecords(FetchRecords event, Emitter emit) async {
    emit(Loading());
    try {
      final datas = await databaseservice.queryAllRows();
      List<Medicinemodel> records = datas
          .map((e) => Medicinemodel.fromJson(e))
          .toList();

      records.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));

      emit(Fetched(medicinemodel: records));
    } catch (e) {
      emit(Failed(message: e.toString()));
    }
  }

  void _onUpdateRecords(UpdateRecords event, Emitter emit) async {
    emit(Loading());
    try {
      await databaseservice.updateStatus(event.id, event.isCompleted);
      emit(Success());
      add(FetchRecords());
    } catch (e) {
      emit(Failed(message: e.toString()));
    }
  }

  void _onDeleteRecord(DeleteRecord event, Emitter emit) async {
    emit(Loading());
    try {
      await NotificationService.cancelNotification(event.id);

      await databaseservice.deleteMedication(event.id);

      emit(Success());

      add(FetchRecords());
    } catch (e) {
      emit(Failed(message: e.toString()));
    }
  }

  @override
  void onChange(Change<MedicineState> change) {
    // TODO: implement onChange
    debugPrint(change.currentState.toString());
    debugPrint(change.nextState.toString());
    super.onChange(change);
  }
}
