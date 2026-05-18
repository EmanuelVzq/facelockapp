import 'package:flutter/material.dart';
import '../colors.dart';
import '../widgets/facelock_app_bar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FaceLockAppBar(showProfile: true),

              // System Status
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border:
                        Border.all(color: AppColors.border, width: 0.5),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('ESTADO DEL SISTEMA',
                              style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 10,
                                  letterSpacing: 1.5)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                    color: AppColors.greenLight,
                                    shape: BoxShape.circle),
                              ),
                              const SizedBox(width: 8),
                              const Text('Activo y Seguro',
                                  style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Live Stream
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text('Transmisión en Vivo',
                            style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.red,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('EN VIVO',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: const Color(0xFF050E18),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: AppColors.blueLight.withOpacity(0.3),
                            width: 1),
                      ),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(13),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: RadialGradient(
                                  center: const Alignment(0, 0.3),
                                  radius: 1.2,
                                  colors: const [
                                    Color(0xFF1A3A4A),
                                    Color(0xFF050E18),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Center(
                            child: Container(
                              width: 100,
                              height: 120,
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: AppColors.blueLight, width: 2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: 12,
                            child: Row(
                              children: [
                                const Icon(Icons.videocam,
                                    color: Colors.white, size: 14),
                                const SizedBox(width: 4),
                                Text('CAM PUERTA PRINCIPAL',
                                    style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                          const Positioned(
                            top: 10,
                            right: 12,
                            child: Row(
                              children: [
                                Icon(Icons.face,
                                    color: AppColors.greenLight, size: 14),
                                SizedBox(width: 4),
                                Text('RECONOCIMIENTO FACIAL ACTIVO',
                                    style: TextStyle(
                                        color: AppColors.greenLight,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Quick Actions
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Acciones Rápidas',
                        style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    _QuickAction(
                        icon: Icons.lock_open_outlined,
                        label: 'DESBLOQUEAR PUERTA',
                        color: AppColors.textPrimary),
                    const SizedBox(height: 10),
                    _QuickAction(
                        icon: Icons.lightbulb_outline,
                        label: 'LUZ DE ACCIÓN',
                        color: AppColors.textPrimary),
                    const SizedBox(height: 10),
                    _QuickAction(
                        icon: Icons.emergency,
                        label: 'LLAMAR EMERGENCIA',
                        color: Colors.white,
                        bgColor: AppColors.red),
                    const SizedBox(height: 10),
                    _QuickAction(
                        icon: Icons.volume_up_outlined,
                        label: 'ALERTA DE SONIDO',
                        color: AppColors.textPrimary),
                  ],
                ),
              ),

              // Recent Activity
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Actividad Reciente',
                        style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    _ActivityItem(
                      icon: Icons.person_outline,
                      iconColor: AppColors.blueLight,
                      iconBg: AppColors.blue.withOpacity(0.2),
                      title: 'David Miller',
                      subtitle: 'Reconocido en la puerta principal',
                      time: '14:22 PM',
                    ),
                    _ActivityItem(
                      icon: Icons.inventory_2_outlined,
                      iconColor: AppColors.greenLight,
                      iconBg: AppColors.green.withOpacity(0.2),
                      title: 'Paquete Detectado',
                      subtitle: 'Entrega en el porche frontal',
                      time: '12:05 PM',
                    ),
                    _ActivityItem(
                      icon: Icons.person_off_outlined,
                      iconColor: AppColors.redLight,
                      iconBg: AppColors.red.withOpacity(0.2),
                      title: 'Visitante Desconocido',
                      subtitle: 'Visitante no identificado en las puertas',
                      time: '09:15 AM',
                      warning: true,
                    ),
                    _ActivityItem(
                      icon: Icons.pets_outlined,
                      iconColor: AppColors.textSecondary,
                      iconBg: AppColors.border,
                      title: 'Movimiento en el Jardín',
                      subtitle: 'Activado por: Animal (Gato)',
                      time: 'Ayer',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── QUICK ACTION ─────────────────────────────────────────────────────────────

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color? bgColor;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: bgColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: bgColor == null
            ? Border.all(color: AppColors.border, width: 0.5)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 14),
                Text(label,
                    style: TextStyle(
                        color: color,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2)),
                const Spacer(),
                Icon(Icons.chevron_right,
                    color: color.withOpacity(0.6), size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── ACTIVITY ITEM ────────────────────────────────────────────────────────────

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;
  final String time;
  final bool warning;

  const _ActivityItem({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.time,
    this.warning = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: warning
            ? const Border(
                left: BorderSide(color: AppColors.redLight, width: 3))
            : Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration:
                BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14)),
                Text(subtitle,
                    style: const TextStyle(
                        color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Text(time,
              style: const TextStyle(
                  color: AppColors.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}