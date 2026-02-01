import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:qur_an/blocs/location/location_event.dart';
import 'package:qur_an/blocs/location/location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  LocationBloc() : super(LocationInitial()) {
    on<FetchDeviceLocation>(_fetchDeviceLocation);
  }

  Future<void> _fetchDeviceLocation(
    FetchDeviceLocation event,
    Emitter<LocationState> emit,
  ) async {
    emit(const LocationLoading(message: 'Mencari lokasi Anda...'));
    LocationPermission permission;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        emit(const LocationFailure(message: 'Izin lokasi ditolak. Aplikasi memerlukan izin ini untuk mengetahui jadwal sholat.'));
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
       emit(const LocationFailure(message: 'Izin lokasi ditolak. Aplikasi memerlukan izin ini untuk mengetahui jadwal sholat.'));
       return;
    }

    try {

      emit(const LocationLoading(message: 'Mengambil sinyal GPS...'));
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      ).timeout(const Duration(seconds: 15));

      emit(const LocationLoading(message: 'Menerjemahkan lokasi...'));
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      final place = placemarks[0];
      final String regency = place.subAdministrativeArea ?? '';
      final String city = place.locality ?? '';

      String namaKota = regency.isNotEmpty ? regency : city;
      bool serviceEnabled;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(LocationSuccess(namaKota: 'KOTA MALANG'));
      } else if (namaKota.isNotEmpty) {
        emit(LocationSuccess(namaKota: namaKota));
      } else {
        emit(LocationSuccess(namaKota: 'KOTA MALANG'));
      }
    } catch (e) {
      emit(LocationSuccess(namaKota: 'KOTA MALANG'));
    }
  }
}
