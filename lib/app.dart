import 'package:material_ui/material_ui.dart';
import 'package:num_generator/pages/number_generator_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: NumberGeneratorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
