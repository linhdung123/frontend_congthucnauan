class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final String? token;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.token,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json)? fromJsonT,
  ) {
    return ApiResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'],
      data: json['data'] == null
          ? null
          : fromJsonT != null
              ? fromJsonT(json['data'])
              : json['data'],
    );
  }

  @override
  String toString() {
    return 'ApiResponse{success: $success, message: $message, data: $data, token: $token}';
  }
}

