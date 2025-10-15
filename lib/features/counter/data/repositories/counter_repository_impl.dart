import 'package:dartz/dartz.dart';
import 'package:andrea/core/error/exceptions.dart';
import 'package:andrea/core/error/failures.dart';
import 'package:andrea/features/counter/domain/entities/counter.dart';
import 'package:andrea/features/counter/domain/repositories/counter_repository.dart';
import 'package:andrea/features/counter/data/datasources/counter_local_data_source.dart';

class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource localDataSource;

  CounterRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Counter>> getCounter() async {
    try {
      final localCounter = await localDataSource.getLastCounter();
      return Right(localCounter);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Counter>> incrementCounter() async {
    try {
      final localCounter = await localDataSource.incrementCounter();
      return Right(localCounter);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
