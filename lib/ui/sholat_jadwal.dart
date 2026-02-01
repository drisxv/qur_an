import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qur_an/blocs/sholat/sholat_bloc.dart';
import 'package:qur_an/blocs/sholat/sholat_event.dart';
import 'package:qur_an/blocs/sholat/sholat_state.dart';

class SholatJadwalPage extends StatefulWidget {
  final String namaKota;

  const SholatJadwalPage({super.key, required this.namaKota});

  @override
  State<SholatJadwalPage> createState() => _SholatJadwalPageState();
}

class _SholatJadwalPageState extends State<SholatJadwalPage> {
  @override
  void initState() {
    super.initState();
    context.read<SholatBloc>().add(FetchJadwalSholat(namaKota: widget.namaKota));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Sholat'),
      ),
      body: BlocBuilder<SholatBloc, SholatState>(
        builder: (context, state) {
          if (state is SholatLoading || state is SholatInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SholatError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  state.message,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          if (state is SholatLoaded) {
            final data = state.jadwalSholat['data'];
            final jadwalData = data['jadwal'];
            final jadwal = jadwalData[jadwalData.keys.first];

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text(
                            data['kabko'] ?? '-',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            jadwal['tanggal'] ?? '-',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildJadwalCard(context, jadwal),
                ],
              ),
            );
          }

          return const Center(child: Text('Silakan mulai pencarian.'));
        },
      ),
    );
  }

  Widget _buildJadwalCard(BuildContext context, Map<String, dynamic> jadwal) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          children: [
            _buildJadwalRow(context, 'Imsak', jadwal['imsak'] ?? '--:--'),
            _buildJadwalRow(context, 'Subuh', jadwal['subuh'] ?? '--:--'),
            _buildJadwalRow(context, 'Terbit', jadwal['terbit'] ?? '--:--'),
            _buildJadwalRow(context, 'Dhuha', jadwal['dhuha'] ?? '--:--'),
            _buildJadwalRow(context, 'Dzuhur', jadwal['dzuhur'] ?? '--:--'),
            _buildJadwalRow(context, 'Ashar', jadwal['ashar'] ?? '--:--'),
            _buildJadwalRow(context, 'Maghrib', jadwal['maghrib'] ?? '--:--'),
            _buildJadwalRow(context, 'Isya', jadwal['isya'] ?? '--:--'),
          ],
        ),
      ),
    );
  }

  Widget _buildJadwalRow(BuildContext context, String waktu, String jam) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            waktu,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(
            jam,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}
