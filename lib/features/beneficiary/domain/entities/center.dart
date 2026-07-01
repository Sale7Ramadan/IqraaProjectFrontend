import 'package:equatable/equatable.dart';

class Center extends Equatable {
  const Center({required this.id, required this.name, required this.location});

  final int id;
  final String name;
  final String location;

  @override
  List<Object?> get props => [id, name, location];
}
