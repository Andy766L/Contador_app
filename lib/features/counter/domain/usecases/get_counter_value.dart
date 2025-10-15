import 'package:dartz/dartz.dart';
import 'package:andrea/core/error/failures.dart';
import 'package:andrea/core/usecases/usecase.dart';
import 'package:andrea/features/counter/domain/entities/counter.dart';
import 'package:andrea/features/counter/domain/repositories/counter_repository.dart';

class GetCounterValue implements UseCase<Counter, NoParams> {
  final CounterRepository repository;

  GetCounterValue(this.repository);

  @override
  Future<Either<Failure, Counter>> call(NoParams params) async {
    return await repository.getCounter();
  }
}
