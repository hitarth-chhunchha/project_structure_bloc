import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  @JsonKey(name: "code")
  final int code;
  @JsonKey(name: "status")
  final bool status;
  @JsonKey(name: "message", defaultValue: "")
  final String message;
  @JsonKey(name: "data")
  final T? jsonData;

  ApiResponse({
    this.code = 0,
    this.message = "",
    this.jsonData,
    this.status = false,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);
}
