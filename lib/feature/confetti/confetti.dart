// ignore_for_file: always_use_package_imports, always_put_required_named_parameters_first, prefer_asserts_with_message, use_named_constants, type_annotate_public_apis, avoid_catches_without_on_clauses, prefer_int_literals, document_ignores
// Third-party confetti package — lint rules suppressed to preserve original code.

import 'dart:math';

import 'package:flutter/material.dart';

import 'constants.dart';
import 'enums/blast_directionality.dart';
import 'enums/confetti_controller_state.dart';
import 'particle.dart';
import 'particle_stats.dart';

class ConfettiWidget extends StatefulWidget {
  const ConfettiWidget({
    super.key,
    required this.confettiController,
    this.emissionFrequency = 0.02,
    this.numberOfParticles = 10,
    this.maxBlastForce = 20,
    this.minBlastForce = 5,
    this.blastDirectionality = BlastDirectionality.directional,
    this.blastDirection = pi,
    this.gravity = 0.2,
    this.shouldLoop = false,
    this.displayTarget = false,
    this.colors,
    this.strokeColor = Colors.black,
    this.strokeWidth = 0,
    this.minimumSize = const Size(20, 10),
    this.maximumSize = const Size(30, 15),
    this.particleDrag = 0.05,
    this.canvas,
    this.pauseEmissionOnLowFrameRate = true,
    this.createParticlePath,
    this.child,
  })  : assert(
          emissionFrequency >= 0 &&
              emissionFrequency <= 1 &&
              numberOfParticles > 0 &&
              maxBlastForce > 0 &&
              minBlastForce > 0 &&
              maxBlastForce > minBlastForce,
        ),
        assert(gravity >= 0 && gravity <= 1),
        assert(strokeWidth >= 0);

  /// Animasyonu kontrol eder.
  final ConfettiController confettiController;

  final double maxBlastForce;
  final double minBlastForce;
  final BlastDirectionality blastDirectionality;
  final double blastDirection;
  final Path Function(Size size)? createParticlePath;
  final double gravity;
  final double emissionFrequency;
  final int numberOfParticles;
  final bool shouldLoop;
  final bool displayTarget;
  final List<Color>? colors;
  final double strokeWidth;
  final Color strokeColor;
  final Size minimumSize;
  final Size maximumSize;
  final double particleDrag;
  final Size? canvas;
  final bool pauseEmissionOnLowFrameRate;
  final Widget? child;

  @override
  State<ConfettiWidget> createState() => _ConfettiWidgetState();
}

class _ConfettiWidgetState extends State<ConfettiWidget>
    with SingleTickerProviderStateMixin {
  final GlobalKey _particleSystemKey = GlobalKey();

  late AnimationController _animController;
  late Animation<double> _animation;
  late ParticleSystem _particleSystem;

  late Offset _emitterPosition;
  Size _screenSize = const Size(0, 0);

  @override
  void initState() {
    super.initState();
    widget.confettiController.addListener(_handleChange);

    _particleSystem = ParticleSystem(
      emissionFrequency: widget.emissionFrequency,
      numberOfParticles: widget.numberOfParticles,
      maxBlastForce: widget.maxBlastForce,
      minBlastForce: widget.minBlastForce,
      gravity: widget.gravity,
      blastDirection: widget.blastDirection,
      blastDirectionality: widget.blastDirectionality,
      colors: widget.colors,
      minimumSize: widget.minimumSize,
      maximumSize: widget.maximumSize,
      particleDrag: widget.particleDrag,
      createParticlePath: widget.createParticlePath,
    );

    _particleSystem.addListener(_particleSystemListener);
    _initAnimation();
  }

  void _initAnimation() {
    _animController = AnimationController(
      vsync: this,
      duration: widget.confettiController.duration,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_animController);
    _animation
      ..addListener(_animationListener)
      ..addStatusListener(_animationStatusListener);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.confettiController.state == ConfettiControllerState.playing) {
        _startAnimation();
        _startEmission();
      }
    });
  }

  void _handleChange() {
    if (widget.confettiController.state == ConfettiControllerState.playing) {
      _startAnimation();
      _startEmission();
    } else if (widget.confettiController.state ==
        ConfettiControllerState.stopped) {
      _stopEmission();
    } else if (widget.confettiController.state ==
        ConfettiControllerState.stoppedAndCleared) {
      _stopEmission(clearAllParticles: true);
    } else if (widget.confettiController.state ==
        ConfettiControllerState.disposed) {
      _stopEmission(clearAllParticles: true);
    }
  }

  late var lastTime = DateTime.now().millisecondsSinceEpoch;

  void _animationListener() {
    if (_particleSystem.particleSystemStatus == ParticleSystemStatus.finished) {
      _animController.stop();
      return;
    }
    final currentTime = DateTime.now().millisecondsSinceEpoch;
    final deltaTime = (currentTime - lastTime) / 1000;
    lastTime = currentTime;

    if (deltaTime > kLowLimit) {
      _particleSystem.update(
        kLowLimit,
        pauseEmission: widget.pauseEmissionOnLowFrameRate,
      );
    } else {
      _particleSystem.update(deltaTime);
    }

    widget.confettiController.particleStatsCallback?.call(
      ParticleStats(
        numberOfParticles: _particleSystem.numberOfParticles,
        activeNumberOfParticles: _particleSystem.activeNumberOfParticles,
      ),
    );
  }

  void _animationStatusListener(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      if (!widget.shouldLoop) {
        _stopEmission();
      }
      _continueAnimation();
    }
  }

  void _particleSystemListener() {
    if (_particleSystem.particleSystemStatus == ParticleSystemStatus.finished) {
      _stopAnimation();
    }
  }

  void _startEmission() {
    _particleSystem.startParticleEmission();
  }

  void _stopEmission({bool clearAllParticles = false}) {
    if (_particleSystem.particleSystemStatus == ParticleSystemStatus.stopped) {
      return;
    }
    _particleSystem.stopParticleEmission(clearAllParticles: clearAllParticles);
  }

  void _startAnimation() {
    if (mounted) {
      _setScreenSize();
      _setEmitterPosition();
      _animController.forward(from: 0);
    }
  }

  void _stopAnimation() {
    _animController.stop();
    widget.confettiController.stop();
  }

  void _continueAnimation() {
    _animController.forward(from: 0);
  }

  void _setScreenSize() {
    _screenSize = _getScreenSize();
    _particleSystem.screenSize = _screenSize;
  }

  void _setEmitterPosition() {
    _emitterPosition = _getContainerPosition();
    _particleSystem.particleSystemPosition = _emitterPosition;
  }

  Offset _getContainerPosition() {
    if (mounted) {
      final containerRenderBox =
          _particleSystemKey.currentContext?.findRenderObject() as RenderBox?;
      return containerRenderBox?.localToGlobal(Offset.zero) ?? Offset.zero;
    }
    return Offset.zero;
  }

  Size _getScreenSize() {
    if (mounted) {
      try {
        return widget.canvas ?? MediaQuery.of(context).size;
      } catch (_) {
        return widget.canvas ?? Size.zero;
      }
    }
    return widget.canvas ?? Size.zero;
  }

  void _updatePositionAndSize() {
    if (_getScreenSize() != _screenSize) {
      _setScreenSize();
      _setEmitterPosition();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _updatePositionAndSize();
        });

        return RepaintBoundary(
          child: CustomPaint(
            key: _particleSystemKey,
            willChange: true,
            foregroundPainter: ParticlePainter(
              _animController,
              strokeWidth: widget.strokeWidth,
              strokeColor: widget.strokeColor,
              particles: _particleSystem.particles,
              paintEmitterTarget: widget.displayTarget,
            ),
            child: widget.child,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    widget.confettiController.stop();
    _animController.dispose();
    widget.confettiController.removeListener(_handleChange);
    _particleSystem.removeListener(_particleSystemListener);
    super.dispose();
  }
}

class ParticlePainter extends CustomPainter {
  ParticlePainter(
    Listenable? repaint, {
    required this.particles,
    bool paintEmitterTarget = true,
    Color emitterTargetColor = Colors.black,
    Color strokeColor = Colors.black,
    this.strokeWidth = 0,
  })  : _paintEmitterTarget = paintEmitterTarget,
        _emitterPaint = Paint()
          ..color = emitterTargetColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0,
        _particlePaint = Paint()
          ..color = Colors.green
          ..style = PaintingStyle.fill,
        _particleStrokePaint = Paint()
          ..color = strokeColor
          ..strokeWidth = strokeWidth
          ..style = PaintingStyle.stroke,
        super(repaint: repaint);

  final List<Particle> particles;
  final Paint _emitterPaint;
  final bool _paintEmitterTarget;
  final Paint _particlePaint;
  final Paint _particleStrokePaint;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    if (_paintEmitterTarget) {
      _paintEmitter(canvas);
    }
    _paintParticles(canvas);
  }

  void _paintEmitter(Canvas canvas) {
    const radius = 10.0;
    canvas.drawCircle(Offset.zero, radius, _emitterPaint);
    final path = Path()
      ..moveTo(0, -radius)
      ..lineTo(0, radius)
      ..moveTo(-radius, 0)
      ..lineTo(radius, 0);
    canvas.drawPath(path, _emitterPaint);
  }

  void _paintParticles(Canvas canvas) {
    for (final particle in particles) {
      if (!particle.active) continue;

      final dx = particle.location.dx;
      final dy = particle.location.dy;
      final cosX = cos(particle.angleX);
      final sinX = sin(particle.angleX);
      final cosY = cos(particle.angleY);
      final sinY = sin(particle.angleY);
      final cosZ = particle.rotateZ ? cos(particle.angleZ) : 1.0;
      final sinZ = particle.rotateZ ? sin(particle.angleZ) : 0.0;

      final rotationMatrix4 = Matrix4(
        cosY * cosZ,
        cosX * sinZ + sinX * sinY * cosZ,
        sinX * sinZ - cosX * sinY * cosZ,
        0.0,
        -cosY * sinZ,
        cosX * cosZ - sinX * sinY * sinZ,
        sinX * cosZ + cosX * sinY * sinZ,
        0.0,
        sinY,
        -sinX * cosY,
        cosX * cosY,
        0.001,
        dx,
        dy,
        0.0,
        1.0,
      );

      final finalPath = particle.path.transform(rotationMatrix4.storage);
      canvas.drawPath(finalPath, _particlePaint..color = particle.color);
      if (strokeWidth > 0) {
        canvas.drawPath(finalPath, _particleStrokePaint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

/// Parçacık istatistikleri callback'i.
typedef ParticleStatsCallback = void Function(ParticleStats stats);

class ConfettiController extends ChangeNotifier {
  ConfettiController({
    this.duration = const Duration(seconds: 30),
    this.particleStatsCallback,
  }) : assert(!duration.isNegative && duration.inMicroseconds > 0);

  Duration duration;
  ConfettiControllerState _state = ConfettiControllerState.stopped;

  ConfettiControllerState get state => _state;

  final ParticleStatsCallback? particleStatsCallback;

  void play() {
    _state = ConfettiControllerState.playing;
    notifyListeners();
  }

  void stop({bool clearAllParticles = false}) {
    if (_state == ConfettiControllerState.disposed) return;

    if (clearAllParticles) {
      _state = ConfettiControllerState.stoppedAndCleared;
    } else {
      _state = ConfettiControllerState.stopped;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _state = ConfettiControllerState.disposed;
    notifyListeners();
    super.dispose();
  }
}
