import 'package:flutter/material.dart';
import '../colors.dart';
import '../widgets/facelock_app_bar.dart';

class VisitsScreen extends StatelessWidget {
  const VisitsScreen({super.key});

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
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Visitas Recientes',
                        style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 26,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text(
                        'Monitoreo en tiempo real de todas las detecciones faciales.',
                        style: TextStyle(
                            color: AppColors.textSecondary, fontSize: 13)),
                    const SizedBox(height: 20),

                    // John Doe — Safe
                    VisitCard(
                      name: 'John Doe',
                      time: '10:42 AM • Today',
                      status: 'Safe',
                      statusColor: AppColors.greenLight,
                      statusBg: AppColors.green.withOpacity(0.2),
                      avatarColor: const Color(0xFF2A3F5F),
                      actions: [
                        VisitAction(
                            icon: Icons.verified_user_outlined,
                            label: 'Verificado',
                            color: AppColors.textSecondary),
                        VisitAction(
                            icon: Icons.history,
                            label: 'Registro',
                            color: AppColors.textSecondary),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Unknown Face — Warning
                    VisitCard(
                      name: 'Rostro Desconocido',
                      time: '09:15 AM • Puerta Frontal',
                      status: 'Advertencia',
                      statusColor: Colors.white,
                      statusBg: AppColors.red,
                      statusIcon: Icons.error_outline,
                      timeColor: AppColors.redLight,
                      borderColor: AppColors.red.withOpacity(0.5),
                      avatarColor: const Color(0xFF2A1A1A),
                      avatarIcon: Icons.help_outline,
                      isUnknown: true,
                      actions: [
                        VisitAction(
                            icon: Icons.person_add_outlined,
                            label: 'Guardar Rostro',
                            color: AppColors.blueLight),
                        VisitAction(
                            icon: Icons.campaign_outlined,
                            label: 'Reportar',
                            color: AppColors.redLight),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Jane Smith — Safe
                    VisitCard(
                      name: 'Jane Smith',
                      time: '08:45 AM • Side Entrance',
                      status: 'Safe',
                      statusColor: AppColors.greenLight,
                      statusBg: AppColors.green.withOpacity(0.2),
                      avatarColor: const Color(0xFF1A2F3F),
                      actions: [
                        VisitAction(
                            icon: Icons.verified_user_outlined,
                            label: 'Verified',
                            color: AppColors.textSecondary),
                        VisitAction(
                            icon: Icons.history,
                            label: 'Log',
                            color: AppColors.textSecondary),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Unknown Face — Low Quality
                    VisitCard(
                      name: 'Rostro Desconocido',
                      time: '06:22 AM • Entrada',
                      status: 'Baja Calidad',
                      statusColor: AppColors.textSecondary,
                      statusBg: AppColors.border,
                      avatarColor: AppColors.card,
                      avatarIcon: Icons.no_photography_outlined,
                      isLowQuality: true,
                      actions: [
                        VisitAction(
                            icon: Icons.search,
                            label: 'Mejorar',
                            color: AppColors.blueLight),
                        VisitAction(
                            icon: Icons.delete_outline,
                            label: 'Descartar',
                            color: AppColors.textSecondary),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Load older
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.card,
                          foregroundColor: AppColors.textSecondary,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: const Text('CARGAR VISITAS ANTERIORES',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5)),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── VISIT CARD ───────────────────────────────────────────────────────────────

class VisitCard extends StatelessWidget {
  final String name;
  final String time;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final IconData? statusIcon;
  final Color? timeColor;
  final Color? borderColor;
  final Color avatarColor;
  final IconData? avatarIcon;
  final bool isUnknown;
  final bool isLowQuality;
  final List<VisitAction> actions;

  const VisitCard({
    super.key,
    required this.name,
    required this.time,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    required this.avatarColor,
    required this.actions,
    this.statusIcon,
    this.timeColor,
    this.borderColor,
    this.avatarIcon,
    this.isUnknown = false,
    this.isLowQuality = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border:
            Border.all(color: borderColor ?? AppColors.border, width: 0.8),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: avatarColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    avatarIcon ?? Icons.person,
                    color: AppColors.textSecondary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.access_time,
                              size: 12,
                              color: timeColor ?? AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(time,
                              style: TextStyle(
                                  color:
                                      timeColor ?? AppColors.textSecondary,
                                  fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: statusBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (statusIcon != null) ...[
                        Icon(statusIcon, color: statusColor, size: 13),
                        const SizedBox(width: 4),
                      ] else if (!isLowQuality) ...[
                        Icon(Icons.check_circle_outline,
                            color: statusColor, size: 13),
                        const SizedBox(width: 4),
                      ],
                      Text(status,
                          style: TextStyle(
                              color: statusColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(color: AppColors.border, height: 0.5),
          IntrinsicHeight(
            child: Row(
              children: actions.asMap().entries.map((e) {
                final isLast = e.key == actions.length - 1;
                return Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: !isLast
                          ? const Border(
                              right: BorderSide(
                                  color: AppColors.border, width: 0.5))
                          : null,
                    ),
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: Icon(e.value.icon,
                          size: 15, color: e.value.color),
                      label: Text(e.value.label,
                          style: TextStyle(
                              color: e.value.color,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                      style: TextButton.styleFrom(
                        padding:
                            const EdgeInsets.symmetric(vertical: 12),
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── VISIT ACTION MODEL ───────────────────────────────────────────────────────

class VisitAction {
  final IconData icon;
  final String label;
  final Color color;

  const VisitAction({
    required this.icon,
    required this.label,
    required this.color,
  });
}