import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qur_an/helpers/api.dart';
import 'package:qur_an/helpers/api_url.dart';
import 'quran_event.dart';
import 'quran_state.dart';

class QuranBloc extends Bloc<QuranEvent, QuranState> {
  final Api api;

  QuranBloc(this.api) : super(QuranInitial()) {
    on<FetchSurahList>(_fetchSurahList);
    on<FetchSurahDetail>(_fetchSurahDetail);
  }

  Future<void> _fetchSurahList(
    FetchSurahList event,
    Emitter<QuranState> emit,
  ) async {
    emit(QuranLoading());
    try {
      final response = await api.get(ApiUrl.santriKodingApi);
      emit(
        QuranSurahListLoaded(
          surahList: List<Map<String, dynamic>>.from(response),
        ),
      );
    } catch (e) {
      emit(QuranError(message: e.toString()));
    }
  }

  Future<void> _fetchSurahDetail(
    FetchSurahDetail event,
    Emitter<QuranState> emit,
  ) async {
    final currentState = state;
    List<Map<String, dynamic>> surahList = [];
    if (currentState is QuranSurahListLoaded) {
      surahList = currentState.surahList;
    } else if (currentState is QuranSurahDetailLoaded) {
      surahList = currentState.surahList;
    }
    try {
      final response = await api.get(
        ApiUrl.detailSurah(event.nomor),
      );
      emit(
        QuranSurahDetailLoaded(
          detailSurah: Map<String, dynamic>.from(response),
          surahList: surahList,
        ),
      );
    } catch (e) {
      emit(QuranError(message: e.toString()));
    }
  }
}
