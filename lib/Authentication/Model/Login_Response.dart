/// message : "OTP sent successfully"
/// status : "success"
/// statuscode : 200
/// data : ""

class LoginResponse {
  LoginResponse({
      String? message, 
      String? status, 
      num? statuscode, 
      String? data,}){
    _message = message;
    _status = status;
    _statuscode = statuscode;
    _data = data;
}

  LoginResponse.fromJson(dynamic json) {
    _message = json['message'];
    _status = json['status'];
    _statuscode = json['statuscode'];
    _data = json['data'];
  }
  String? _message;
  String? _status;
  num? _statuscode;
  String? _data;
LoginResponse copyWith({  String? message,
  String? status,
  num? statuscode,
  String? data,
}) => LoginResponse(  message: message ?? _message,
  status: status ?? _status,
  statuscode: statuscode ?? _statuscode,
  data: data ?? _data,
);
  String? get message => _message;
  String? get status => _status;
  num? get statuscode => _statuscode;
  String? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    map['status'] = _status;
    map['statuscode'] = _statuscode;
    map['data'] = _data;
    return map;
  }

}