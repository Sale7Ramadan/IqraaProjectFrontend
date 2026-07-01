import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iqra_equestrian_schools/core/network/api_exception.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/center.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/entities/horse.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/usecases/get_centers_usecase.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/usecases/get_horses_by_center_usecase.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/domain/usecases/request_to_join_usecase.dart';

part 'beneficiary_state.dart';

class BeneficiaryCubit extends Cubit<BeneficiaryState> {
  BeneficiaryCubit({
    required GetCentersUseCase getCentersUseCase,
    required GetHorsesByCenterUseCase getHorsesByCenterUseCase,
    required RequestToJoinUseCase requestToJoinUseCase,
  }) : _getCentersUseCase = getCentersUseCase,
       _getHorsesByCenterUseCase = getHorsesByCenterUseCase,
       _requestToJoinUseCase = requestToJoinUseCase,
       super(const BeneficiaryState.initial());

  final GetCentersUseCase _getCentersUseCase;
  final GetHorsesByCenterUseCase _getHorsesByCenterUseCase;
  final RequestToJoinUseCase _requestToJoinUseCase;

  Future<void> loadCenters() async {
    emit(state.copyWith(status: BeneficiaryStatus.loadingCenters));
    try {
      final centers = await _getCentersUseCase();
      emit(
        state.copyWith(
          status: BeneficiaryStatus.centersLoaded,
          centers: centers,
          horses: const [],
          clearSelectedCenter: true,
          clearMessage: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: BeneficiaryStatus.failure,
          message: _messageFromError(error),
        ),
      );
    }
  }

  Future<void> selectCenter(Center center) async {
    emit(
      state.copyWith(
        status: BeneficiaryStatus.loadingHorses,
        selectedCenter: center,
        horses: const [],
        clearMessage: true,
      ),
    );
    try {
      final horses = await _getHorsesByCenterUseCase(center.id);
      emit(
        state.copyWith(
          status: BeneficiaryStatus.horsesLoaded,
          selectedCenter: center,
          horses: horses,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: BeneficiaryStatus.failure,
          selectedCenter: center,
          message: _messageFromError(error),
        ),
      );
    }
  }

  Future<void> requestToJoin() async {
    final center = state.selectedCenter;
    if (center == null) {
      emit(
        state.copyWith(
          status: BeneficiaryStatus.failure,
          message: 'يرجى اختيار المركز أولا',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: BeneficiaryStatus.submittingJoinRequest,
        clearMessage: true,
      ),
    );

    try {
      final message = await _requestToJoinUseCase(center.id);
      emit(
        state.copyWith(
          status: BeneficiaryStatus.joinRequestSuccess,
          selectedCenter: center,
          message: message,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: BeneficiaryStatus.failure,
          selectedCenter: center,
          message: _messageFromError(error),
        ),
      );
    }
  }

  String _messageFromError(Object error) {
    if (error is ApiException) return error.message;
    return 'حدث خطأ غير متوقع';
  }
}
