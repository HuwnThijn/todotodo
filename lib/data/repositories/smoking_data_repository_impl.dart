import 'package:oziquitsmoking/data/models/smoking_data_model.dart';

import '../datasources/smoking_data_datasource.dart';

class SmokingDataRepositoryImpl implements SmokingDataRepository {
  final SmokingDataDatasource datasource;

  SmokingDataRepositoryImpl({required this.datasource});

  @override
  Future<void> saveSmokingData(SmokingDataModel smokingData) {
    return datasource.saveSmokingData(smokingData);
  }

  @override
  Future<SmokingDataModel?> getSmokingData() {
    return datasource.getSmokingData();
  }

  @override
  Future<void> updateSmokingData(SmokingDataModel smokingData) {
    return datasource.updateSmokingData(smokingData);
  }

  @override
  Future<void> deleteSmokingData() {
    return datasource.deleteSmokingData();
  }

  @override
  Future<bool> hasSmokingData() {
    return datasource.hasSmokingData();
  }
}