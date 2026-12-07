import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/local_session_photos.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('session_photos_');
  });
  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  Future<File> write(String name, {int size = 10, DateTime? modified}) async {
    final f = File(p.join(dir.path, name));
    await f.writeAsBytes(List.filled(size, 7));
    if (modified != null) await f.setLastModified(modified);
    return f;
  }

  test('mengurutkan menurut nomor di akhir nama (2 sebelum 10)', () async {
    for (final n in ['CR1_10.jpg', 'CR1_2.jpg', 'CR1_0.jpg', 'CR1_1.png']) {
      await write(n);
    }
    final list = await listRecentLocalPhotos(dir.path);
    expect(list.map(p.basename).toList(),
        ['CR1_0.jpg', 'CR1_1.png', 'CR1_2.jpg', 'CR1_10.jpg']);
  });

  test('hanya jpg/jpeg/png yang tidak kosong', () async {
    await write('a_0.jpg');
    await write('a_1.JPEG');
    await write('a_2.txt');
    await write('a_3.jpg', size: 0);
    final list = await listRecentLocalPhotos(dir.path);
    expect(list.map(p.basename).toSet(), {'a_0.jpg', 'a_1.JPEG'});
  });

  test('foto lama (sisa sesi sebelumnya) tidak ikut', () async {
    await write('a_0.jpg');
    await write('a_1.jpg',
        modified: DateTime.now().subtract(const Duration(hours: 5)));
    final list = await listRecentLocalPhotos(dir.path);
    expect(list.map(p.basename).toList(), ['a_0.jpg']);
  });

  test('folder tidak ada -> kosong', () async {
    expect(await listRecentLocalPhotos(p.join(dir.path, 'nope')), isEmpty);
  });

  test('resolveSessionPhotoPaths: state dipakai bila ada', () async {
    await write('a_0.jpg');
    final r = await resolveSessionPhotoPaths(
      statePaths: ['/x/a_9.jpg', ' '],
      folderResolver: () => dir.path,
    );
    expect(r, ['/x/a_9.jpg']);
  });

  test('resolveSessionPhotoPaths: state kosong -> isi folder disk', () async {
    await write('a_0.jpg');
    await write('a_1.jpg');
    final r = await resolveSessionPhotoPaths(
      statePaths: const [],
      folderResolver: () => dir.path,
    );
    expect(r.map(p.basename).toList(), ['a_0.jpg', 'a_1.jpg']);
  });

  test('resolveSessionPhotoPaths: folderResolver melempar -> kosong, tidak crash',
      () async {
    final r = await resolveSessionPhotoPaths(
      statePaths: const [],
      folderResolver: () => throw StateError('Photos Path cannot be empty.'),
    );
    expect(r, isEmpty);
  });

  test('readLocalPhotoBytes: file ada -> byte; tidak ada/kosong -> null', () async {
    final f = await write('a_0.jpg', size: 5);
    expect((await readLocalPhotoBytes(f.path))!.length, 5);
    expect(await readLocalPhotoBytes(p.join(dir.path, 'nope.jpg')), isNull);
    final empty = await write('b_0.jpg', size: 0);
    expect(await readLocalPhotoBytes(empty.path), isNull);
  });
}
