import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/horse.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/repositories/beneficiary_repository.dart';

class GetHorsesByCenterUseCase {
  const GetHorsesByCenterUseCase(this._repository);

  final BeneficiaryRepository _repository;

  Future<List<Horse>> call(int centerId) {
    return _repository.getHorsesByCenter(centerId);
  }
}
