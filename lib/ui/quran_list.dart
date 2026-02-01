import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qur_an/blocs/quran/quran_bloc.dart';
import 'package:qur_an/blocs/quran/quran_event.dart';
import 'package:qur_an/blocs/quran/quran_state.dart';
import 'package:qur_an/ui/quran_detail.dart';

class QuranListPage extends StatefulWidget {
  const QuranListPage({super.key});

  @override
  State<QuranListPage> createState() => _QuranListPageState();
}

class _QuranListPageState extends State<QuranListPage> {
  @override
  void initState() {
    super.initState();
    if (context.read<QuranBloc>().state is! QuranSurahListLoaded &&
        context.read<QuranBloc>().state is! QuranSurahDetailLoaded) {
      context.read<QuranBloc>().add(FetchSurahList());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Surah'),
      ),
      body: BlocBuilder<QuranBloc, QuranState>(
        builder: (context, state) {
          List<Map<String, dynamic>>? surahList;

          if (state is QuranSurahListLoaded) {
            surahList = state.surahList;
          } else if (state is QuranSurahDetailLoaded) {
            surahList = state.surahList;
          }

          if (state is QuranLoading && surahList == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is QuranError) {
            return Center(child: Text(state.message));
          }

          if (surahList != null) {
            return ListView.separated(
              itemCount: surahList.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final surah = surahList![index];

                return ListTile(
                  leading: CircleAvatar(
                    child: Text(
                      surah['nomor'].toString(),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  title: Text(
                    surah['nama_latin'] ?? '-',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    surah['arti'] ?? '-',
                  ),
                  trailing: Text(
                    '${surah['jumlah_ayat']} ayat',
                    style: const TextStyle(fontSize: 12),
                  ),
                  onTap: () {
                    context.read<QuranBloc>().add(FetchSurahDetail(surah['nomor']));
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const QuranDetailPage(),
                      ),
                    );
                  },
                );
              },
            );
          }

          return const Center(child: Text('Memuat daftar surah...'));
        },
      ),
    );
  }
}
