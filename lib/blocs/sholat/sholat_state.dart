abstract class SholatState {}

class SholatInitial extends SholatState {}

class SholatLoading extends SholatState {}

class SholatLoaded extends SholatState {
  final Map<String, dynamic> jadwalSholat;

  SholatLoaded({required this.jadwalSholat});
}

class SholatError extends SholatState {
  final String message;

  SholatError({required this.message});
}
