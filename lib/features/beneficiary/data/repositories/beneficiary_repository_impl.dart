import 'package:iqra_equestrian_schools/features/beneficiary/data/datasources/beneficiary_remote_data_source.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/center.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/horse.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/repositories/beneficiary_repository.dart';

class BeneficiaryRepositoryImpl implements BeneficiaryRepository {
  BeneficiaryRepositoryImpl(this._remoteDataSource);

  final BeneficiaryRemoteDataSource _remoteDataSource;

  @override
  Future<List<Center>> getCenters() => _remoteDataSource.getCenters();

  @override
  Future<List<Horse>> getHorsesByCenter(int centerId) {
    return _remoteDataSource.getHorsesByCenter(centerId);
  }

  @override
  Future<String> requestToJoin(int centerId) {
    return _remoteDataSource.requestToJoin(centerId);
  }
}
