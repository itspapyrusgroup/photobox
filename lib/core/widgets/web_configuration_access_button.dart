import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';

class WebConfigurationAccessButton extends StatelessWidget {
  const WebConfigurationAccessButton({super.key});

  Future<void> _requestAccess(BuildContext context) async {
    final authorized = await showDialog<bool>(
      context: context,
      builder: (_) => const _ConfigurationAccessDialog(),
    );

    if (authorized == true && context.mounted) {
      context.pushNamed(AppPaths.configurations.path);
    }
  }

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: 'Open configuration',
        child: Material(
          color: Colors.black.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: () => _requestAccess(context),
            borderRadius: BorderRadius.circular(12),
            child: const SizedBox(
              width: 48,
              height: 48,
              child: Icon(Icons.settings_outlined, color: Colors.black54),
            ),
          ),
        ),
      );
}

class _ConfigurationAccessDialog extends StatefulWidget {
  const _ConfigurationAccessDialog();

  @override
  State<_ConfigurationAccessDialog> createState() =>
      _ConfigurationAccessDialogState();
}

class _ConfigurationAccessDialogState
    extends State<_ConfigurationAccessDialog> {
  final _codeController = TextEditingController();
  bool _hasError = false;

  void _submit() {
    if (_codeController.text == '232946') {
      Navigator.of(context).pop(true);
    } else {
      setState(() => _hasError = true);
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Configuration access'),
        content: TextField(
          controller: _codeController,
          autofocus: true,
          obscureText: true,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Access code',
            errorText: _hasError ? 'Incorrect code' : null,
          ),
          onSubmitted: (_) => _submit(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _submit,
            child: const Text('Continue'),
          ),
        ],
      );
}
