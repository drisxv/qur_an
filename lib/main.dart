import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qur_an/blocs/location/location_bloc.dart';
import 'package:qur_an/blocs/location/location_event.dart';
import 'package:qur_an/blocs/location/location_state.dart';
import 'package:qur_an/blocs/quran/quran_bloc.dart';
import 'package:qur_an/blocs/sholat/sholat_bloc.dart';
import 'package:qur_an/helpers/api.dart';
import 'package:qur_an/ui/bottom_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final Api api = Api();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LocationBloc()),
        BlocProvider(create: (_) => QuranBloc(api)),
        BlocProvider(create: (_) => SholatBloc(api)),
      ],
      child: MaterialApp(
        title: 'Muslim Indonesia',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Plus Jakarta Sans',
          colorSchemeSeed: Colors.green,
        ),
        debugShowCheckedModeBanner: false,
        home: const LocationPage(),
      ),
    );
  }
}


class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  @override
  void initState() {
    super.initState();
    context.read<LocationBloc>().add(FetchDeviceLocation());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LocationBloc, LocationState>(
        listener: (context, state) {
          if (state is LocationSuccess) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => BottomNavigationPage(namaKota: state.namaKota),
              ),
            );
          }
        },
        child: BlocBuilder<LocationBloc, LocationState>(
          builder: (context, state) {
            bool isLoading = state is LocationLoading || state is LocationInitial;

            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isLoading)
                      const CircularProgressIndicator(),
                    if (state is LocationFailure)
                      Icon(
                        Icons.error_outline,
                        color: Colors.red.shade400,
                        size: 60,
                      ),
                    const SizedBox(height: 24),

                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 32),

                    if (state is LocationFailure)
                      ElevatedButton.icon(
                        onPressed: () => context.read<LocationBloc>().add(FetchDeviceLocation()),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Coba Lagi'),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
