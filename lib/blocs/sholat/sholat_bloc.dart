import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qur_an/helpers/api.dart';
import 'package:qur_an/helpers/api_url.dart';
import 'package:qur_an/blocs/sholat/sholat_event.dart';
import 'package:qur_an/blocs/sholat/sholat_state.dart';

class SholatBloc extends Bloc<SholatEvent, SholatState> {
  final Api api;

  SholatBloc(this.api) : super(SholatInitial()) {
    on<FetchJadwalSholat>(_fetchJadwalSholat);
  }

  Future<void> _fetchJadwalSholat(
      FetchJadwalSholat event,
      Emitter<SholatState> emit,
      ) async {
    emit(SholatLoading());

    try {
      final responseKota = await api.get(ApiUrl.semuaKota);
      final List<dynamic> semuaKota = responseKota['data'];
      final String keyword = event.namaKota;
      Map<String, dynamic>? kotaDitemukan;

      try {
        final keywordRegex = RegExp('\\b$keyword\\b', caseSensitive: false);
        kotaDitemukan = semuaKota.firstWhere(
              (kota) =>
              keywordRegex.hasMatch(kota['lokasi'] as String? ?? ''),
        );
      } catch (_) {
        kotaDitemukan = null;
      }

      if (kotaDitemukan == null) {
        emit(
          SholatError(
            message:
            "Kota '${event.namaKota}' tidak ditemukan dalam daftar jadwal sholat.",
          ),
        );
        return;
      }

      final String idKota = kotaDitemukan['id'] as String;
      final responseJadwal = await api.get(ApiUrl.jadwalSholatHariIni(idKota));
      final Map<String, dynamic> jadwalData = Map<String, dynamic>.from(responseJadwal);
      emit(SholatLoaded(jadwalSholat: jadwalData));
    } catch (e) {
      emit(SholatError(message: e.toString()));
    }
  }
}
