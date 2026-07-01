import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/center.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/horse.dart';

abstract class BeneficiaryRepository {
  Future<List<Center>> getCenters();

  Future<List<Horse>> getHorsesByCenter(int centerId);

  Future<String> requestToJoin(int centerId);
}
