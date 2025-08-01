class ApiState<T> {
  final bool? success;
  final T? data;
  final String message;

  ApiState({this.success, this.data, required this.message});

  factory ApiState.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiState(
      success: json['success'] as bool?,
      data: fromJsonT != null ? fromJsonT(json['data']) : null,
      message: json['message'] as String,
    );
  }
}
