class Authmodel {
  final bool status;
  final String message;
  final Map<String, dynamic>? data;

  Authmodel({
    required this.status,
    required this.message,
    this.data,
  });

  factory Authmodel.fromJson(Map<String, dynamic> json) {
    return Authmodel(
      status: json['status'],
      message: json['message'],
      data: json['data'],
    );
  }
}