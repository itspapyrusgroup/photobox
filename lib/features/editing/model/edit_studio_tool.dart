import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';

/// Alat di halaman edit gabungan. Layout digabung ke Latar: memilih latar sekaligus menentukan
/// layout (template slot foto) yang dipakai latar tersebut, sehingga pelanggan tidak memilih
/// layout terpisah.
enum EditStudioTool {
  filter('Filter', Icons.auto_awesome_outlined, StudioColors.pink),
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

  final layoutActive = active(service?.layoutPageActive);
  final backgroundActive = active(service?.backgroundPageActive);

  return [
    if (active(service?.filterPageActive)) EditStudioTool.filter,
    // Latar & layout satu tab: latar menentukan layout.
    if (layoutActive || backgroundActive) EditStudioTool.background,
    if (active(service?.stickerPageActive)) EditStudioTool.stickers,
  ];
});
