import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:poputchik/injection_container.dart' as di;
import 'package:poputchik/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: GetIt.I<AppRouter>().config(),
      debugShowCheckedModeBanner: false,
    );
  }
}
