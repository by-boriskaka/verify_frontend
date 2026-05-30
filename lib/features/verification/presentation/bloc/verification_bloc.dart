import 'package:flutter_bloc/flutter_bloc.dart';
import 'verification_event.dart';
import 'verification_state.dart';
import '../../data/models/verification_model.dart';

class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
  VerificationBloc() : super(VerificationInitial()) {
    on<FetchVerificationData>((event, emit) async {
      emit(VerificationLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));

        final mockData = VerificationModel(
          documentType: "Sürüjilik şahadatnamasy",
          documentNumber: "A**35 52**I",
          birthDate: "18.04.1985",
          fullName: "АЙРАНОВ МЕРДАН\nДОВЛЕТОВИЧ",
        );

        emit(VerificationSuccess(data: mockData));
      } catch (e) {
        emit(VerificationError(message: "Maglumatlary ýükläp bolmady!"));
      }
    });
  }
}
