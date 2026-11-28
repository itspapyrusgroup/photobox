import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';

class WebConfigurationAccessButton extends StatelessWidget {
  const WebConfigurationAccessButton({super.key});

  Future<void> _requestAccess(BuildContext context) async {
    final codeController = TextEditingController();
    var hasError = false;

    final authorized = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Configuration access'),
          content: TextField(
            controller: codeController,
            autofocus: true,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Access code',
              errorText: hasError ? 'Incorrect code' : null,
            ),
            onSubmitted: (_) => _submit(
              dialogContext,
              codeController,
              setDialogState,
              (value) => hasError = value,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => _submit(
                dialogContext,
                codeController,
                setDialogState,
                (value) => hasError = value,
              ),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );

    codeController.dispose();
    if (authorized == true && context.mounted) {
      context.pushNamed(AppPaths.configurations.path);
    }
  }

  void _submit(
    BuildContext context,
    TextEditingController controller,
    StateSetter setDialogState,
    ValueChanged<bool> setError,
  ) {
    if (controller.text == '232946') {
      Navigator.of(context).pop(true);
    } else {
      setDialogState(() => setError(true));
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
