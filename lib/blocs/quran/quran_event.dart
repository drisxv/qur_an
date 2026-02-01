abstract class QuranEvent {}

class FetchSurahList extends QuranEvent {}

class FetchSurahDetail extends QuranEvent {
  final int nomor;

  FetchSurahDetail(this.nomor);
}
