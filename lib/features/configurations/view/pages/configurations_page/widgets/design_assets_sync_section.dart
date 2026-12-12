import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/section.dart';
import 'package:papyrusphotobox/features/editing/repositories/design_assets_sync_repository.dart';

class DesignAssetsSyncSection extends ConsumerStatefulWidget {
  const DesignAssetsSyncSection({super.key});

  @override
  ConsumerState<DesignAssetsSyncSection> createState() =>
      _DesignAssetsSyncSectionState();
}

class _DesignAssetsSyncSectionState
    extends ConsumerState<DesignAssetsSyncSection> {
  bool _isSyncing = false;
  int _completed = 0;
  int _total = 0;

  Future<void> _syncAssets() async {
    setState(() {
      _isSyncing = true;
      _completed = 0;
      _total = 0;
    });

    try {
      final count = await DesignAssetsSyncRepository(ref).sync(
        onProgress: (completed, total) {
          if (mounted) {
            setState(() {
              _completed = completed;
              _total = total;
            });
          }
        },
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Sync complete: $count assets saved locally.')),
        );
      }
    } catch (error, stackTrace) {
      debugPrint('Design asset sync failed: $error\n$stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Asset sync failed: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSyncing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = _total == 0 ? null : _completed / _total;

    return Section(
      title: 'Offline Editing Assets',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Download filters, backgrounds, and stickers to this device. '
            'Cached assets load from local storage during editing.',
            style: TextStyle(fontSize: 16.h),
          ),
          SizedBox(height: 18.h),
          FilledButton.icon(
            onPressed: _isSyncing ? null : _syncAssets,
            icon: _isSyncing
                ? SizedBox.square(
                    dimension: 18.h,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            label: Text(_isSyncing ? 'Syncing assets...' : 'Sync assets'),
          ),
          if (_isSyncing) ...[
            SizedBox(height: 14.h),
            LinearProgressIndicator(value: progress),
            if (_total > 0)
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Text('$_completed / $_total assets'),
              ),
          ],
        ],
      ),
    );
  }
}
