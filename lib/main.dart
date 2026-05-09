import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/locations/data/models/location_model.dart';
import 'features/locations/presentation/bloc/locations_bloc.dart';
import 'features/locations/presentation/bloc/locations_event.dart';
import 'features/locations/presentation/pages/location_list_page.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(LocationModelAdapter());
  
  // Initialize Dependency Injection
  await di.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<LocationsBloc>()..add(GetLocationsEvent()),
        ),
      ],
      child: MaterialApp(
        title: 'Rick and Morty Locations',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          useMaterial3: true,
        ),
        home: const LocationListPage(),
      ),
    );
  }
}
