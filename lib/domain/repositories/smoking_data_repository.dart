import 'package:oziquitsmoking/data/models/smoking_data_model.dart';

abstract class SmokingDataRepository {
  Future<void> saveSmokingData(SmokingDataModel smokingData);
  Future<SmokingDataModel?> getSmokingData();
  Future<void> updateSmokingData(SmokingDataModel smokingData);
  Future<void> deleteSmokingData();
  Future<bool> hasSmokingData();
}