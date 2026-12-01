import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import 'bloc/character_bloc.dart';
import 'bloc_observer.dart';
import 'data/repositories/character_repo.dart';
import 'ui/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  Bloc.observer = const AppBlocObserver();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => CharacterRepo(),
      child: BlocProvider(
        create: (context) =>
            CharacterBloc(characterRepo: context.read<CharacterRepo>()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Rick and Morty: найди персонажа',
          theme: ThemeData(
            brightness: Brightness.dark,
            colorSchemeSeed: Colors.lightGreen,
          ),
          home: const HomePage(),
        ),
      ),
    );
  }
}
