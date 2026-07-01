import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/center.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/repositories/beneficiary_repository.dart';

class GetCentersUseCase {
  const GetCentersUseCase(this._repository);

  final BeneficiaryRepository _repository;

  Future<List<Center>> call() => _repository.getCenters();
}
