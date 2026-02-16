import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
class Failure with _$Failure {
  const factory Failure.database({
    required String message,
    String? code,
    dynamic error,
  }) = DatabaseFailure;

  const factory Failure.validation({
    required String message,
    String? field,
  }) = ValidationFailure;

  const factory Failure.notFound({
    required String message,
    String? resource,
  }) = NotFoundFailure;

  const factory Failure.unauthorized({
    required String message,
  }) = UnauthorizedFailure;

  const factory Failure.unknown({
    required String message,
    dynamic error,
  }) = UnknownFailure;

  const factory Failure.fileOperation({
    required String message,
    dynamic error,
  }) = FileOperationFailure;

  const factory Failure.scan({
    required String message,
    dynamic error,
  }) = ScanFailure;
}
