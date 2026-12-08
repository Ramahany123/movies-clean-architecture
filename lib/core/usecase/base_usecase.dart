import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:clean_architecture/core/utils/result.dart';
import 'package:equatable/equatable.dart';

abstract class BaseUsecase<T, Parameters> {
  Future<Result<T, Failure>> call(Parameters parameters);
}

class NoParameters extends Equatable {
  const NoParameters();

  @override
  List<Object?> get props => [];
}
