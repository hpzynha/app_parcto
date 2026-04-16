import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../features/registrar_gasto/registrar_gasto_sheet.dart';

class MainShell extends StatelessWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;

    return Scaffold(
      body: child,
      bottomNavigationBar: _ParctoNavBar(location: location),
      floatingActionButton: FloatingActionButton(
        onPressed: () => RegistrarGastoSheet.show(context),
        backgroundColor: AppColors.accent,
        child: const Icon(Icons.add, color: Colors.white, size: 26),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

class _ParctoNavBar extends StatelessWidget {
  final String location;
  const _ParctoNavBar({required this.location});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: AppColors.surf,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: SizedBox(
        height: 56,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(icon: Icons.grid_view_rounded,  label: 'início',   rota: '/',         ativo: location == '/'),
            _NavItem(icon: Icons.bar_chart_rounded,  label: 'parcelas', rota: '/parcelas', ativo: location == '/parcelas'),
            const SizedBox(width: 56), // espaço do FAB
            _NavItem(icon: Icons.show_chart_rounded, label: 'projeção', rota: '/projecao', ativo: location == '/projecao'),
            _NavItem(icon: Icons.person_outline_rounded, label: 'perfil', rota: '/perfil', ativo: false),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String rota;
  final bool ativo;

  const _NavItem({required this.icon, required this.label, required this.rota, required this.ativo});

  @override
  Widget build(BuildContext context) {
    final cor = ativo ? AppColors.accent : AppColors.muted;
    return GestureDetector(
      onTap: () => context.go(rota),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: cor, size: 22),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 10, color: cor)),
        ],
      ),
    );
  }
}
