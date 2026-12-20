import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/features/camera/edsdk_camera.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';

class CameraExposureSettings extends StatefulWidget {
  const CameraExposureSettings({super.key});

  @override
  State<CameraExposureSettings> createState() => _CameraExposureSettingsState();
}

class _CameraExposureSettingsState extends State<CameraExposureSettings> {
  final _camera = const LinuxGPhoto2Camera();
  List<_CameraSetting> _settings = const [];
  bool _isLoading = true;
  String? _error;
  String? _updating;
  final Map<String, double> _rangeValues = {};

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final settings = isWebPlatform
          ? (await const WebGPhoto2Camera().getSettings())
              .map((setting) => _CameraSetting(
                    name: setting.name,
                    label: setting.label,
                    value: setting.value,
                    choices: setting.choices,
                    isRange: setting.isRange,
                    rangeMin: setting.rangeMin,
                    rangeMax: setting.rangeMax,
                    rangeStep: setting.rangeStep,
                    rangeValue: setting.rangeValue,
                  ))
              .toList()
          : isWindowsPlatform
              ? (await const EdsdkCamera().getSettings())
                  .map((setting) => _CameraSetting(
                        name: setting.name,
                        label: setting.label,
                        value: setting.value,
                        choices: setting.choices,
                        isRange: setting.isRange,
                        rangeMin: setting.rangeMin,
                        rangeMax: setting.rangeMax,
                        rangeStep: setting.rangeStep,
                        rangeValue: setting.rangeValue,
                      ))
                  .toList()
              : (await _camera.getSettings())
              .map((setting) => _CameraSetting(
                    name: setting.name,
                    label: setting.label,
                    value: setting.value,
                    choices: setting.choices,
                    isRange: setting.isRange,
                    rangeMin: setting.rangeMin,
                    rangeMax: setting.rangeMax,
                    rangeStep: setting.rangeStep,
                    rangeValue: setting.rangeValue,
                  ))
              .toList();
      if (!mounted) return;
      setState(() {
        _settings = settings;
        for (final setting in settings.where((setting) => setting.isRange)) {
          _rangeValues[setting.name] = setting.rangeValue;
        }
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _setSetting(
    _CameraSetting setting,
    String value,
  ) async {
    setState(() => _updating = setting.name);
    try {
      if (isWebPlatform) {
        await const WebGPhoto2Camera()
            .setSetting(name: setting.name, value: value);
      } else if (isWindowsPlatform) {
        await const EdsdkCamera()
            .setSetting(name: setting.name, value: value);
      } else {
        await _camera.setSetting(name: setting.name, value: value);
      }
      await _loadSettings();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update ${setting.label}: $error')),
      );
    } finally {
      if (mounted) setState(() => _updating = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Row(
        children: [
          Expanded(child: Text('Could not read camera settings: $_error')),
          IconButton(onPressed: _loadSettings, icon: const Icon(Icons.refresh)),
        ],
      );
    }
    if (_settings.isEmpty) {
      return Row(
        children: [
          const Expanded(
            child:
                Text('This camera does not expose adjustable camera controls.'),
          ),
          IconButton(onPressed: _loadSettings, icon: const Icon(Icons.refresh)),
        ],
      );
    }

    return Column(
      spacing: 16.h,
      children: [
        for (final setting in _settings)
          if (setting.isRange)
            _rangeSetting(setting)
          else
            DropdownButtonFormField<String>(
              value: setting.choices.contains(setting.value)
                  ? setting.value
                  : null,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: setting.label,
                suffixIcon: _updating == setting.name
                    ? Padding(
                        padding: EdgeInsets.all(12.h),
                        child: SizedBox.square(
                          dimension: 18.h,
                          child:
                              const CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : null,
              ),
              items: setting.choices
                  .map((choice) => DropdownMenuItem(
                        value: choice,
                        child: Text(
                          choice,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: MyColors.mineSharft),
                        ),
                      ))
                  .toList(),
              onChanged: _updating == null
                  ? (value) {
                      if (value != null && value != setting.value) {
                        _setSetting(setting, value);
                      }
                    }
                  : null,
            ),
      ],
    );
  }

  Widget _rangeSetting(_CameraSetting setting) {
    final min = setting.rangeMin;
    final max = setting.rangeMax;
    if (max <= min) return const SizedBox.shrink();
    final value = (_rangeValues[setting.name] ?? setting.rangeValue)
        .clamp(min, max)
        .toDouble();
    final step = setting.rangeStep;
    final divisions = step > 0 ? ((max - min) / step).round() : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('${setting.label}: ${_displayNumber(value)}'),
        Slider(
          min: min,
          max: max,
          value: value,
          divisions: divisions != null && divisions > 0 && divisions <= 1000
              ? divisions
              : null,
          onChanged: _updating == null
              ? (next) => setState(() => _rangeValues[setting.name] = next)
              : null,
          onChangeEnd: _updating == null
              ? (next) => _setSetting(setting, _displayNumber(next))
              : null,
        ),
      ],
    );
  }

  String _displayNumber(double value) => value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toString();
}

class _CameraSetting {
  const _CameraSetting({
    required this.name,
    required this.label,
    required this.value,
    required this.choices,
    required this.isRange,
    required this.rangeMin,
    required this.rangeMax,
    required this.rangeStep,
    required this.rangeValue,
  });
  final String name;
  final String label;
  final String value;
  final List<String> choices;
  final bool isRange;
  final double rangeMin;
  final double rangeMax;
  final double rangeStep;
  final double rangeValue;
}
