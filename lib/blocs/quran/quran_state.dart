abstract class QuranState {}

class QuranInitial extends QuranState {}

class QuranLoading extends QuranState {}

class QuranSurahListLoaded extends QuranState {
  final List<Map<String, dynamic>> surahList;
  QuranSurahListLoaded({required this.surahList});
}

class QuranSurahDetailLoaded extends QuranState {
  final Map<String, dynamic> detailSurah;
  final List<Map<String, dynamic>> surahList;
  QuranSurahDetailLoaded({
    required this.detailSurah,
    required this.surahList,
  });
}

class QuranError extends QuranState {
  final String message;
  QuranError({required this.message});
}
