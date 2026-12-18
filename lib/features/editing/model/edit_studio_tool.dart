import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';

/// Alat di halaman edit gabungan (menggantikan 4 halaman terpisah: filter, layout, background, stiker).
enum EditStudioTool {
  filter('Filter', Icons.auto_awesome_outlined, StudioColors.pink),
  layout('Layout', Icons.dashboard_outlined, StudioColors.lilac),
  background('Latar', Icons.wallpaper_outlined, StudioColors.mint),
  stickers('Stiker', Icons.emoji_emotions_outlined, StudioColors.butter);

  const EditStudioTool(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

/// Alat yang aktif untuk layanan perangkat ini, dengan aturan yang sama seperti urutan halaman edit lama
/// (aplikasi pelanggan: semua aktif; tab cabang: mengikuti pengaturan layanan).
final editStudioToolsProvider = Provider<List<EditStudioTool>>((ref) {
  final service = ref
      .watch(deviceConfigurationsNotifierProvider.select((v) => v.serviceType));

  bool active(bool? flag) => isCustomerPlatform || (flag ?? false);

  return [
    if (active(service?.filterPageActive)) EditStudioTool.filter,
    if (active(service?.layoutPageActive)) EditStudioTool.layout,
    if (active(service?.backgroundPageActive)) EditStudioTool.background,
    if (active(service?.stickerPageActive)) EditStudioTool.stickers,
  ];
});
