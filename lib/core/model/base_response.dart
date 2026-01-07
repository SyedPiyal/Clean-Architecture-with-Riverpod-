import 'dart:core';
import 'package:json_annotation/json_annotation.dart';
import '../utils/enum/api_result.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  BaseResponse({
    this.data,
    this.statusCode = 0,
    this.message = '',
    this.errors,
  });

  @JsonKey(name: 'data')
  T? data;
  String message;
  int statusCode;
  Map<String, List<String>>? errors;

  APIResultType get type {
    if (statusCode == 200) {
      return APIResultType.success;
    } else if (statusCode == 401) {
      return APIResultType.unauthorized;
    } else {
      return APIResultType.error;
    }
  }

  String get error => errors != null
      ? errors!.length > 0
            ? errors!.values.map((e) => e.join(',')).join('\n')
            : message
      : message;

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    Function(dynamic) create,
  ) {
    final error = json['errors'] == null
        ? null
        : json['errors'] as Map<String, dynamic>;
    return BaseResponse(
      message: json['message'] ?? '',
      statusCode: json['status'] ?? 404,
      data: json['data'] == null ? null : create(json['data']),
      errors: error?.map(
        (key, value) => MapEntry(key, List<String>.from(value.map((x) => x))),
      ),
    );
  }
}
