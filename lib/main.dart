import 'package:flutter/widgets.dart';
import 'package:pokedex_app/app/app.dart';
import 'package:pokedex_app/bootstrap.dart';

Future<void> main() async {
  await bootstrap();
  runApp(const PokedexApp());
}
