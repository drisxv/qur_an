abstract class SholatEvent {}

class FetchJadwalSholat extends SholatEvent {
  final String namaKota;

  FetchJadwalSholat({required this.namaKota});
}
