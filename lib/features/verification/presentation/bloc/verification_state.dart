import '../../data/models/verification_model.dart';

abstract class VerificationState {}

class VerificationInitial extends VerificationState {}

class VerificationLoading extends VerificationState {}

class VerificationSuccess extends VerificationState {
  final VerificationModel data;
  VerificationSuccess({required this.data});
}

class VerificationError extends VerificationState {
  final String message;
  VerificationError({required this.message});
}
