import 'package:chat_app/core/theme/app_theme.dart';
import 'package:chat_app/core/utils/service_locator.dart';
import 'package:chat_app/spalch_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://mlmehubrockezqxqebvp.supabase.co',
    publishableKey: 'sb_publishable_-ck7bS57PpqInZYyuKCpyw_0CDF8A-Y',
  );
  setupServiceLocator();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashView(),
    );
  }
}
