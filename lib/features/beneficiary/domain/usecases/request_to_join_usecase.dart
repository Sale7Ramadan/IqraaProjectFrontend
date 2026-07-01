import 'package:iqra_equestrian_schools/features/beneficiary/domain/repositories/beneficiary_repository.dart';

class RequestToJoinUseCase {
  const RequestToJoinUseCase(this._repository);

  final BeneficiaryRepository _repository;

  Future<String> call(int centerId) => _repository.requestToJoin(centerId);
}
