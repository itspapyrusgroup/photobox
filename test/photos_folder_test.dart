import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/model/configurations_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/photos_folder.dart';
import 'package:papyrusphotobox/features/configurations/model/environment_model.dart';
import 'package:path/path.dart' as p;

void main() {
  test('resolves a root-level Linux photos path under the home directory', () {
    if (!Platform.isLinux) return;

    final home = Platform.environment['HOME'];
    expect(home, isNotNull);

    final container = ProviderContainer();
    addTearDown(container.dispose);
    container
        .read(configurationsNotifierProvider.notifier)
        .setConfigurations(const ConfigurationsModel(
          environment: EnvironmentModel(photosPath: '/photobox'),
        ));

    final path = container.read(photosFolderProvider('transaction'));
    expect(
      p.dirname(p.dirname(path)),
      p.join(home!, 'photobox'),
    );
  });
}
