/// Confetti animasyonunun mevcut durumu.
enum ConfettiControllerState {
  /// Animasyon oynatılıyor.
  playing,

  /// Animasyon durduruldu.
  stopped,

  /// Animasyon durduruldu ve tüm parçacıklar temizlendi.
  stoppedAndCleared,

  /// Animasyon dispose edildi.
  disposed,
}
