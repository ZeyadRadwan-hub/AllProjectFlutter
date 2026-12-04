class Authmodel {
  bool statusCode;
  String message;

  Authmodel({required this.statusCode, required this.message});

  factory Authmodel.fromJson(Map<String, dynamic> json) {
    return Authmodel(statusCode: json['statusCode'], message: json['message']);
  }
}
