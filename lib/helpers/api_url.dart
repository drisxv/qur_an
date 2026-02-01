class ApiUrl {
  // API SANTRIKODING
  static const String santriKodingApi =
      'https://open-api.my.id/api/quran/surah';

  // API myquran.com
  static const String myQuranApi =
      'https://api.myquran.com/v3/sholat';

  // Get API SANTRIKODING
  static String detailSurah(int nomor) =>
      '$santriKodingApi/$nomor';

  // Get semua kota sholat
  static const String semuaKota =
      '$myQuranApi/kota/semua';

  // Get jadwal sholat hari ini (ID STRING)
  static String jadwalSholatHariIni(String id) =>
      '$myQuranApi/jadwal/$id/today?tz=Asia%2FJakarta';
}
