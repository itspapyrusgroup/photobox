import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';

/// Animasi konsep "Studio Kertas". Di tab, semua animasi mati bila sistem meminta animasi dikurangi
/// (`MediaQuery.disableAnimations`), dan animasi yang berulang dibungkus RepaintBoundary supaya hanya bagian kecil
/// layar yang digambar ulang (PC booth tetap ringan).
///
/// Di Linux, Flutter mengambil tanda ini dari pengaturan GNOME `enable-animations`, yang sering mati di PC booth
/// (mode hemat, remote desktop, atau setelan bawaan image) tanpa ada pengguna yang memintanya. Booth adalah kios,
/// jadi di desktop tanda ini diabaikan; di tab (Android) pengaturan "hapus animasi" tetap dihormati.
bool _reduceMotion(BuildContext context) =>
    isCustomerPlatform &&
    (MediaQuery.maybeDisableAnimationsOf(context) ?? false);

/// True bila animasi Studio Kertas akan berjalan di layar ini (dipakai label diagnostik di beranda).
bool studioAnimationsEnabled(BuildContext context) => !_reduceMotion(context);

/// Muncul sekali: memudar masuk sambil naik sedikit. [delay] untuk efek bergantian (stagger).
class EntranceAnimation extends StatefulWidget {
  const EntranceAnimation({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 520),
    this.offsetY = 28,
    this.fromScale = 1,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;

  /// Jarak awal (px) di bawah posisi akhir.
  final double offsetY;

  /// Skala awal (mis. 0.9 untuk "meloncat" masuk).
  final double fromScale;

  @override
  State<EntranceAnimation> createState() => _EntranceAnimationState();
}

class _EntranceAnimationState extends State<EntranceAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _curve =
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
  late final Animation<double> _fade =
      CurvedAnimation(parent: _controller, curve: Curves.easeOut);

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion(context)) return widget.child;

    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = _curve.value;
        final scale = widget.fromScale + (1 - widget.fromScale) * t;
        return Opacity(
          opacity: _fade.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, widget.offsetY * (1 - t)),
            child: Transform.scale(scale: scale, child: child),
          ),
        );
      },
    );
  }
}

/// Cincin yang terus berdenyut keluar dari [child] (ajakan "sentuh saya" untuk tombol utama).
class PulseRing extends StatefulWidget {
  const PulseRing({
    super.key,
    required this.child,
    this.color = StudioColors.ink,
    this.borderRadius = const BorderRadius.all(Radius.circular(999)),
    this.period = const Duration(milliseconds: 1700),
  });

  final Widget child;
  final Color color;
  final BorderRadius borderRadius;
  final Duration period;

  @override
  State<PulseRing> createState() => _PulseRingState();
}

class _PulseRingState extends State<PulseRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.period)..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion(context)) return widget.child;

    return RepaintBoundary(
      child: Stack(
        // passthrough: bila induknya memberi lebar pasti, tombol di dalamnya ikut selebar itu.
        fit: StackFit.passthrough,
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = Curves.easeOut.transform(_controller.value);
                  return Transform.scale(
                    scale: 1 + 0.16 * t,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: widget.borderRadius,
                        border: Border.all(
                          color: widget.color.withValues(alpha: 0.45 * (1 - t)),
                          width: 6,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

/// Potongan kertas pastel yang jatuh sekali (perayaan: kode ditemukan, sesi selesai). Tidak menangkap sentuhan.
class PaperConfetti extends StatefulWidget {
  const PaperConfetti({
    super.key,
    this.count = 42,
    this.duration = const Duration(milliseconds: 3200),
    this.seed,
  });

  final int count;
  final Duration duration;
  final int? seed;

  @override
  State<PaperConfetti> createState() => _PaperConfettiState();
}

class _PaperConfettiState extends State<PaperConfetti>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.duration)..forward();
  late final List<_Piece> _pieces = _Piece.generate(
    widget.count,
    math.Random(widget.seed ?? DateTime.now().millisecondsSinceEpoch),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion(context)) return const SizedBox.shrink();

    return IgnorePointer(
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            if (_controller.isCompleted) return const SizedBox.shrink();
            return CustomPaint(
              size: Size.infinite,
              painter: _ConfettiPainter(_pieces, _controller.value),
            );
          },
        ),
      ),
    );
  }
}

class _Piece {
  _Piece(this.x, this.delay, this.speed, this.sway, this.spin, this.size,
      this.color);

  final double x; // 0..1 posisi horizontal
  final double delay; // 0..0.35 dari durasi
  final double speed; // faktor jatuh
  final double sway; // amplitudo goyang (fraksi lebar)
  final double spin; // putaran (radian)
  final Size size;
  final Color color;

  static const _colors = [
    StudioColors.pink,
    StudioColors.lilac,
    StudioColors.sky,
    StudioColors.mint,
    StudioColors.powder,
    StudioColors.butter,
    StudioColors.rose,
  ];

  static List<_Piece> generate(int count, math.Random r) => [
        for (var i = 0; i < count; i++)
          _Piece(
            r.nextDouble(),
            r.nextDouble() * 0.35,
            0.8 + r.nextDouble() * 0.6,
            0.01 + r.nextDouble() * 0.03,
            (r.nextDouble() - 0.5) * 10,
            Size(14 + r.nextDouble() * 14, 9 + r.nextDouble() * 8),
            _colors[i % _colors.length],
          ),
      ];
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.pieces, this.t);

  final List<_Piece> pieces;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (final p in pieces) {
      final local = ((t - p.delay) / (1 - p.delay)).clamp(0.0, 1.0);
      if (local <= 0) continue;
      final y = -40 + (size.height + 80) * local * p.speed;
      if (y > size.height + 40) continue;
      final x = size.width * p.x +
          math.sin(local * math.pi * 4 + p.x * 10) * size.width * p.sway;
      paint.color = p.color.withValues(alpha: local > 0.85 ? (1 - local) / 0.15 : 1);
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(p.spin * local)
        ..drawRect(
          Rect.fromCenter(
              center: Offset.zero, width: p.size.width, height: p.size.height),
          paint,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter oldDelegate) => oldDelegate.t != t;
}

/// Kilatan putih seperti blitz setiap kali [trigger] berubah dari false menjadi true (saat foto diambil).
class CameraFlash extends StatefulWidget {
  const CameraFlash({super.key, required this.trigger});

  final bool trigger;

  @override
  State<CameraFlash> createState() => _CameraFlashState();
}

class _CameraFlashState extends State<CameraFlash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );

  @override
  void didUpdateWidget(CameraFlash oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger && !oldWidget.trigger) _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion(context)) return const SizedBox.shrink();

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final v = _controller.value;
          if (v == 0 || v == 1) return const SizedBox.shrink();
          return ColoredBox(
            color: Colors.white.withValues(alpha: 0.9 * (1 - v)),
          );
        },
      ),
    );
  }
}

/// Gambar tinggi yang digeser perlahan naik-turun di dalam bingkainya (kolase foto di layar awal booth).
class SlowPanImage extends StatefulWidget {
  const SlowPanImage({
    super.key,
    required this.image,
    required this.width,
    required this.imageHeight,
    this.period = const Duration(seconds: 40),
  });

  final ImageProvider image;
  final double width;
  final double imageHeight;
  final Duration period;

  @override
  State<SlowPanImage> createState() => _SlowPanImageState();
}

class _SlowPanImageState extends State<SlowPanImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.period)
        ..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = Image(
      image: widget.image,
      width: widget.width,
      height: widget.imageHeight,
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
    );

    return SizedBox(
      width: widget.width,
      child: LayoutBuilder(builder: (context, constraints) {
        final viewport = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : widget.imageHeight;
        final travel = math.max(0.0, widget.imageHeight - viewport);

        return ClipRect(
          child: OverflowBox(
            alignment: Alignment.topCenter,
            minHeight: widget.imageHeight,
            maxHeight: widget.imageHeight,
            child: _reduceMotion(context) || travel == 0
                ? image
                : RepaintBoundary(
                    child: AnimatedBuilder(
                      animation: _controller,
                      child: image,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(
                          0,
                          -travel *
                              Curves.easeInOut.transform(_controller.value),
                        ),
                        child: child,
                      ),
                    ),
                  ),
          ),
        );
      }),
    );
  }
}

/// Potongan kertas pastel yang melayang pelan di tepi layar (dekorasi layar awal booth). Tidak menangkap sentuhan.
/// Landscape: di tepi kiri/kanan. Portrait: hanya di empat sudut dan lebih kecil (judul memenuhi lebar layar).
class FloatingScraps extends StatefulWidget {
  const FloatingScraps({super.key});

  @override
  State<FloatingScraps> createState() => _FloatingScrapsState();
}

class _Scrap {
  const _Scrap(this.x, this.y, this.w, this.h, this.angle, this.color, this.phase);

  final double x;
  final double y;
  final double w;
  final double h;
  final double angle;
  final Color color;
  final double phase;
}

class _FloatingScrapsState extends State<FloatingScraps>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 8))
        ..repeat();

  // Posisi pecahan (0..1) di tepi kiri/kanan agar tidak menimpa isi layar (landscape).
  static const _landscape = <_Scrap>[
    _Scrap(0.04, 0.14, 84, 108, -0.26, StudioColors.pink, 0.0),
    _Scrap(0.10, 0.62, 64, 82, 0.30, StudioColors.sky, 0.25),
    _Scrap(0.03, 0.84, 52, 66, -0.12, StudioColors.butter, 0.55),
    _Scrap(0.90, 0.10, 72, 92, 0.22, StudioColors.lilac, 0.40),
    _Scrap(0.86, 0.52, 88, 112, -0.30, StudioColors.mint, 0.70),
    _Scrap(0.92, 0.82, 58, 74, 0.18, StudioColors.rose, 0.10),
  ];

  static const _portrait = <_Scrap>[
    _Scrap(0.0, 0.0, 64, 82, -0.26, StudioColors.pink, 0.0),
    _Scrap(0.93, 0.0, 56, 72, 0.22, StudioColors.lilac, 0.40),
    _Scrap(0.0, 0.93, 50, 64, -0.12, StudioColors.butter, 0.55),
    _Scrap(0.93, 0.92, 58, 74, 0.18, StudioColors.mint, 0.70),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = _reduceMotion(context);

    return IgnorePointer(
      child: RepaintBoundary(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final portrait = constraints.maxHeight > constraints.maxWidth;
            final scraps = portrait ? _portrait : _landscape;

            return AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = still ? 0.0 : _controller.value;
                return Stack(
                  children: [
                    for (final s in scraps)
                      Positioned(
                        left: constraints.maxWidth * s.x,
                        top: constraints.maxHeight * s.y +
                            math.sin((t + s.phase) * 2 * math.pi) * 14,
                        child: Transform.rotate(
                          angle: s.angle +
                              math.sin((t + s.phase) * 2 * math.pi) * 0.06,
                          child: Container(
                            width: s.w,
                            height: s.h,
                            decoration: BoxDecoration(
                              color: s.color.withValues(alpha: 0.9),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
