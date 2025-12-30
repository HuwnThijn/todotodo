import 'package:oziquitsmoking/data/models/smoking_data_model.dart';

import '../../core/database/database_function.dart';

abstract class SmokingDataRepository {
  Future<void> saveSmokingData(SmokingDataModel smokingData);
  Future<SmokingDataModel?> getSmokingData();
  Future<void> updateSmokingData(SmokingDataModel smokingData);
  Future<void> deleteSmokingData();
  Future<bool> hasSmokingData();
}

class SmokingDataDatasource implements SmokingDataRepository {
  final dbFunction = DatabaseFunction.instance;

  @override
  Future<void> saveSmokingData(SmokingDataModel smokingData) async {
    await dbFunction.saveSmokingData(smokingData);
  }

  @override
  Future<SmokingDataModel?> getSmokingData() async {
    return await dbFunction.getSmokingData();}

  @override
  Future<void> updateSmokingData(SmokingDataModel smokingData) async {
    await dbFunction.saveSmokingData(smokingData);
  }
  @override
  Future<void> deleteSmokingData() async {
    await dbFunction.deleteSmokingData();
  }

  @override
  Future<bool> hasSmokingData() async {
    return await dbFunction.hasSmokingData();
  }
}