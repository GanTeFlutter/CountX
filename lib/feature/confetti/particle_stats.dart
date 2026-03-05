// ignore_for_file: sort_constructors_first, document_ignores
// Third-party confetti package — lint rules suppressed to preserve original code.

class ParticleStats {
  const ParticleStats({
    required this.numberOfParticles,
    required this.activeNumberOfParticles,
  });

  /// Bellekteki toplam parçacık sayısı.
  final int numberOfParticles;

  /// Ekranda aktif ve görünür olan parçacık sayısı.
  final int activeNumberOfParticles;

  factory ParticleStats.empty() =>
      const ParticleStats(numberOfParticles: 0, activeNumberOfParticles: 0);

  @override
  String toString() =>
      'ParticleStats(numberOfParticles: $numberOfParticles, activeParticles: $activeNumberOfParticles)';
}
