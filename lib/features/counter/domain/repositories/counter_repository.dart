import 'package:dartz/dartz.dart';
import 'package:andrea/core/error/failures.dart';
import 'package:andrea/features/counter/domain/entities/counter.dart';

abstract class CounterRepository {
  Future<Either<Failure, Counter>> getCounter();
  Future<Either<Failure, Counter>> incrementCounter();
}
