import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/editing/model/background_option.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Katalog latar untuk pemilih "Latar" yang digabung dengan layout: semua background dari semua
/// layout yang tersedia untuk cabang ini. Dipakai panel latar untuk menampilkan pilihan latar
/// saja; layout yang dipakai ditentukan otomatis lewat [resolveBackgroundOptions].
///
/// AutoDispose: katalog tidak menahan provider katalog lain (mis. daftar layout) tetap hidup
/// setelah pengguna meninggalkan tab Latar.
final backgroundCatalogProvider =
    FutureProvider.autoDispose<List<LayoutBackgroundOffer>>((ref) async {
  final layouts = await ref.watch(getLayoutsProvider.future);
  final repository = ref.watch(editingRepositoryProvider);

  final backgroundsPerLayout = await Future.wait([
    for (final layout in layouts)
      _readAllBackgroundsForLayout(repository, layout.layoutId),
  ]);

  return [
    for (var i = 0; i < layouts.length; i++)
      for (final background in backgroundsPerLayout[i])
        LayoutBackgroundOffer(layout: layouts[i], background: background),
  ];
});

Future<List<LayoutBackgroundModel>> _readAllBackgroundsForLayout(
  EditingRepository repository,
  int layoutId,
) async {
  final items = <LayoutBackgroundModel>[];
  var skip = 0;
  while (true) {
    final result = await repository.getLayoutBackgroundPage(
      layoutId,
      null,
      skip: skip,
      limit: backgroundPageSize,
    );
    final page = result.fold((failure) => throw failure, (page) => page);
    items.addAll(page.items);
    if (page.items.isEmpty || page.items.length < backgroundPageSize) break;
    skip += page.items.length;
  }
  return items;
}
