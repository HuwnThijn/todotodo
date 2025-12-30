class SmokingData {
  final DateTime quitDate;
  final double packPrice;
  final int cigarettesInPack;
  final int cigarettesPerDay;
  final String currencySymbol;
  final String currencyCode;
  SmokingData({
    required this.quitDate,
    required this.packPrice,
    required this.cigarettesInPack,
    required this.cigarettesPerDay,
    required this.currencySymbol,
    required this.currencyCode,
  });

  SmokingData copyWith({
    DateTime? quitDate,
    double? packPrice,
    int? cigarettesInPack,
    int? cigarettesPerDay,
    String? currencySymbol,
    String? currencyCode,
  }) {
    return SmokingData(
      quitDate: quitDate ?? this.quitDate,
      packPrice: packPrice ?? this.packPrice,
      cigarettesInPack: cigarettesInPack ?? this.cigarettesInPack,
      cigarettesPerDay: cigarettesPerDay ?? this.cigarettesPerDay,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      currencyCode: currencyCode ?? this.currencyCode,
    );
  }
}
