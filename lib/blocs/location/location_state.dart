abstract class LocationState {
  final String message;

  const LocationState({this.message = ''});
}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {
  const LocationLoading({required String message}) : super(message: message);
}

class LocationSuccess extends LocationState {
  final String namaKota;

  const LocationSuccess({required this.namaKota}) : super(message: 'Lokasi ditemukan!');
}

class LocationFailure extends LocationState {
  const LocationFailure({required String message}) : super(message: message);
}
