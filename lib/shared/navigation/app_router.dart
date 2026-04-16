import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/auth_page.dart';
import '../../features/home/home_page.dart';
import '../../features/mapa_parcelas/mapa_parcelas_page.dart';
import '../../features/projecao/projecao_page.dart';
import '../widgets/main_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    final session = Supabase.instance.client.auth.currentSession;
    final logado  = session != null;
    final naAuth  = state.matchedLocation == '/auth';
    if (!logado && !naAuth) return '/auth';
    if (logado && naAuth) return '/';
    return null;
  },
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(path: '/',          builder: (c, s) => const HomePage()),
        GoRoute(path: '/parcelas',  builder: (c, s) => const MapaParcelasPage()),
        GoRoute(path: '/projecao',  builder: (c, s) => const ProjecaoPage()),
      ],
    ),
    GoRoute(path: '/auth', builder: (c, s) => const AuthPage()),
  ],
);
