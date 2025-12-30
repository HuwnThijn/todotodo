import 'package:oziquitsmoking/domain/entities/smoking_data.dart';

class SmokingDataModel extends SmokingData{
  SmokingDataModel({
    required super.quitDate,
    required super.packPrice,
    required super.cigarettesInPack,
    required super.cigarettesPerDay,
    required super.currencySymbol,
    required super.currencyCode,
  });
  
  factory SmokingDataModel.fromJson(Map<String, dynamic> json) {
    return SmokingDataModel(
      quitDate: DateTime.parse(json['quitDate'] ?? DateTime.now().toString()),
      packPrice: (json['packPrice'] ?? 0).toDouble(),
      cigarettesInPack: json['cigarettesInPack'] ?? 0,
      cigarettesPerDay: json['cigarettesPerDay'] ?? 0,
      currencySymbol: json['currencySymbol'] ?? '',
      currencyCode: json['currencyCode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['quitDate'] = quitDate.toString();
    data['packPrice'] = packPrice;
    data['cigarettesInPack'] = cigarettesInPack;
    data['cigarettesPerDay'] = cigarettesPerDay;
    data['currencySymbol'] = currencySymbol;
    data['currencyCode'] = currencyCode;
    return data;
  }
}