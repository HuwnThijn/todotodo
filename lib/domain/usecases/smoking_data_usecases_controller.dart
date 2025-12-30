import 'package:oziquitsmoking/data/repositories/smoking_data_repository_impl.dart';
import 'package:oziquitsmoking/domain/repositories/smoking_data_repository.dart'
    as domain;

import '../../data/datasources/smoking_data_datasource.dart';
import '../../data/models/smoking_data_model.dart';
class SmokingDataUsecasesController implements domain.SmokingDataRepository {
  final SmokingDataRepositoryImpl _repository;
  
  SmokingDataUsecasesController()
    : _repository = SmokingDataRepositoryImpl(
        datasource: SmokingDataDatasource(),
      );

  @override
  Future<void> saveSmokingData(smokingData) {
    return _repository.saveSmokingData(smokingData);
  }

  @override
  Future<SmokingDataModel?> getSmokingData() {
    return _repository.getSmokingData();
  }
  @override
  Future<void> updateSmokingData(smokingData) {
    return _repository.updateSmokingData(smokingData);
  }
  @override
  Future<void> deleteSmokingData() {
    return _repository.deleteSmokingData(); 
  }
  @override
  Future<bool> hasSmokingData() {
    return _repository.hasSmokingData();
  }    
}