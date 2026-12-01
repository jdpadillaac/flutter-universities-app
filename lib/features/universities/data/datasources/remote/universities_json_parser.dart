import 'dart:convert';
import 'dart:isolate';

import 'package:injectable/injectable.dart';
import 'package:oxidized/oxidized.dart';
import 'package:universities_app/core/error/data_failure.dart';
import 'package:universities_app/features/universities/data/datasources/remote/dtos/university_dto.dart';
import 'package:universities_app/features/universities/data/datasources/remote/university_dto_mapper.dart';
import 'package:universities_app/features/universities/domain/entities/university.dart';

@lazySingleton
class UniversitiesJsonParser {
  const UniversitiesJsonParser(this._mapper);

  final UniversityDtoMapper _mapper;

  Future<Result<List<University>, DataFailure>> parse(String body) {
    final mapper = _mapper;
    return Isolate.run(() => _parse(body, mapper));
  }

  static Result<List<University>, DataFailure> _parse(
    String body,
    UniversityDtoMapper mapper,
  ) {
    final decoded =
        Result<Object?, Object>.of(
          () => jsonDecode(body) as Object?,
        ).mapErr<DataFailure>(
          (error) => InvalidJsonFailure(message: error.toString()),
        );

    return decoded.andThen((value) => _universitiesFromDecoded(value, mapper));
  }

  static Result<List<University>, DataFailure> _universitiesFromDecoded(
    Object? value,
    UniversityDtoMapper mapper,
  ) {
    if (value is! List<dynamic>) {
      return const Err(
        UnexpectedJsonShapeFailure(message: 'Expected a JSON list.'),
      );
    }

    final universities = <University>[];
    for (final item in value) {
      if (item is! Map) {
        return const Err(
          UnexpectedJsonShapeFailure(message: 'Expected a JSON object.'),
        );
      }

      switch (_universityFromMap(item, mapper)) {
        case Ok(:final value):
          universities.add(value);
        case Err(:final error):
          return Err(error);
      }
    }

    return Ok(universities.toList(growable: false));
  }

  static Result<University, DataFailure> _universityFromMap(
    Map<dynamic, dynamic> item,
    UniversityDtoMapper mapper,
  ) {
    final dto =
        Result<UniversityDto, Object>.of(
          () => UniversityDto.fromJson(Map<String, dynamic>.from(item)),
        ).mapErr<DataFailure>(
          (error) => UnexpectedJsonShapeFailure(message: error.toString()),
        );

    return dto.andThen(
      (value) => Result<University, Object>.of(() => mapper.map(value))
          .mapErr<DataFailure>(
            (error) => UnexpectedJsonShapeFailure(message: error.toString()),
          ),
    );
  }
}
