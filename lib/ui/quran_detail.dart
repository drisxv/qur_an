import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qur_an/blocs/quran/quran_bloc.dart';
import 'package:qur_an/blocs/quran/quran_state.dart';

class QuranDetailPage extends StatelessWidget {
  const QuranDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Surah'),
      ),
      body: BlocBuilder<QuranBloc, QuranState>(
        builder: (context, state) {
          if (state is! QuranSurahDetailLoaded) {
            return const Center(child: CircularProgressIndicator());
          }

          final surah = state.detailSurah;

          if (surah.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final ayatList = surah['ayat'] as List<dynamic>? ?? [];

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            children: [
              Text(
                surah['nama_latin'] ?? '-',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                surah['arti'] ?? '-',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '${surah['jumlah_ayat']} ayat • ${surah['tempat_turun']}',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Colors.grey.shade600),
              ),
              const Divider(height: 48),
              ...ayatList.map((ayat) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        ayat['ar'] ?? '',
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 26,
                          fontFamily: 'LPMQ',
                          height: 2.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        ayat['idn'] ?? '',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Divider(),
                    ],
                  ),
                );
              }).toList(),
            ],
          );
        },
      ),
    );
  }
}
