import 'dart:html' as html;

Future<void> toggle() async {
  final document = html.document;
  if (document.fullscreenElement != null) {
    document.exitFullscreen();
    return;
  }
  await document.documentElement?.requestFullscreen();
}

Future<bool> isActive() async => html.document.fullscreenElement != null;
