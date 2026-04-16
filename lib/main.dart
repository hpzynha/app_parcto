import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'core/services/supabase_service.dart';
import 'core/theme/app_theme.dart';
import 'providers/saldo_provider.dart';
import 'providers/projecao_provider.dart';
import 'providers/transacao_provider.dart';
import 'shared/navigation/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR', null);
  await SupabaseService.initialize();
  runApp(const ParctoApp());
}

class ParctoApp extends StatelessWidget {
  const ParctoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SaldoProvider()),
        ChangeNotifierProvider(create: (_) => ProjecaoProvider()),
        ChangeNotifierProvider(create: (_) => TransacaoProvider()),
      ],
      child: MaterialApp.router(
        title: 'Parcto',
        theme: AppTheme.dark,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
