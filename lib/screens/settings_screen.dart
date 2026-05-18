import 'package:flutter/material.dart';
import '../colors.dart';
import '../widgets/facelock_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _items = [
    ('Notificaciones', Icons.notifications_outlined),
    ('Configuración de Cámara', Icons.videocam_outlined),
    ('Base de Datos de Rostros', Icons.face_outlined),
    ('Registros de Acceso', Icons.history_outlined),
    ('Nivel de Seguridad', Icons.shield_outlined),
    ('Cerrar Sesión', Icons.logout_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FaceLockAppBar(showProfile: true),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Ajustes',
                        style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 26,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 24),
                    ..._items.map(
                      (item) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: AppColors.border, width: 0.5),
                        ),
                        child: ListTile(
                          leading: Icon(item.$2,
                              color: AppColors.textSecondary),
                          title: Text(item.$1,
                              style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 14)),
                          trailing: const Icon(Icons.chevron_right,
                              color: AppColors.textMuted, size: 18),
                          onTap: item.$1 == 'Cerrar Sesión'
                              ? () => Navigator.pushReplacementNamed(
                                  context, '/login')
                              : () {},
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}