import 'package:flutter/material.dart';

class RegistrarGastoSheet extends StatelessWidget {
  const RegistrarGastoSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const RegistrarGastoSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 300,
      child: Center(
        child: Text('Registrar Gasto — em breve', style: TextStyle(color: Colors.white54)),
      ),
    );
  }
}
