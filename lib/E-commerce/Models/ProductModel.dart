class Productmodel {
  bool status;
  String message;
  List<dynamic> data;

  Productmodel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory Productmodel.fromJson(Map<String, dynamic> json) {
    return Productmodel(
      status: json['status'],
      message: json['message'],
      data: json['data'],
    );
  }
}
