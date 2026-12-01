class Cartmodel {
  String message;
  bool status;
  List<dynamic>? data;
  Cartmodel({required this.status, required this.message, required this.data});

  factory Cartmodel.fromJson(Map<String, dynamic> json) {
    return Cartmodel(
      status: json['status'],
      message: json['message'],
      data: json['data'],
    );
  }
}
