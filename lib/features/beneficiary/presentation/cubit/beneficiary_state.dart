part of 'beneficiary_cubit.dart';

enum BeneficiaryStatus {
  initial,
  loadingCenters,
  centersLoaded,
  loadingHorses,
  horsesLoaded,
  submittingJoinRequest,
  joinRequestSuccess,
  failure,
}

class BeneficiaryState extends Equatable {
  const BeneficiaryState({
    this.status = BeneficiaryStatus.initial,
    this.centers = const [],
    this.horses = const [],
    this.selectedCenter,
    this.message,
  });

  final BeneficiaryStatus status;
  final List<Center> centers;
  final List<Horse> horses;
  final Center? selectedCenter;
  final String? message;

  const BeneficiaryState.initial() : this();

  BeneficiaryState copyWith({
    BeneficiaryStatus? status,
    List<Center>? centers,
    List<Horse>? horses,
    Center? selectedCenter,
    String? message,
    bool clearSelectedCenter = false,
    bool clearMessage = false,
  }) {
    return BeneficiaryState(
      status: status ?? this.status,
      centers: centers ?? this.centers,
      horses: horses ?? this.horses,
      selectedCenter: clearSelectedCenter
          ? null
          : selectedCenter ?? this.selectedCenter,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, centers, horses, selectedCenter, message];
}
