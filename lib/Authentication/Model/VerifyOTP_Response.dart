/// message : "Otp verified"
/// status : "success"
/// statuscode : 200
/// data : {"user":{"driverID":65,"name":"SUBHASH 1601","phone":"9625674548","license_number":"UP2220110013267","license_image":null},"token":"eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3NoaXByaWRlci5ldGZiZXRhLmluL2FwaS92ZXJpZnktb3RwIiwiaWF0IjoxNzI4OTI4NzYxLCJleHAiOjE3Mjg5MzIzNjEsIm5iZiI6MTcyODkyODc2MSwianRpIjoiQ2ZUSTFqQVpRZUN5YmpheiIsInN1YiI6IjY1IiwicHJ2IjoiOTE5YzMyNmQ0M2FiMTUxOWE4YmEzYjg1ODZiNjg3NTJlOGM4MzgwNyJ9.u9_LNUF8U_wNqsz2kW3f8_fZftWX2lPEprA_QPC837I"}

class VerifyOtpResponse {
  VejrifyOtpResponse({
    String? message,
    String? status,
    num? statuscode,
    Data? data,
  }) {
    _message = message;
    _status = status;
    _statuscode = statuscode;
    _data = data;
  }

  VerifyOtpResponse.fromJson(dynamic json) {
    _message = json['message'];
    _status = json['status'];
    _statuscode = json['statuscode'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  String? _message;
  String? _status;
  num? _statuscode;
  Data? _data;

  VerifyOtpResponse copyWith({
    String? message,
    String? status,
    num? statuscode,
    Data? data,
  }) =>
      VejrifyOtpResponse(
        message: message ?? _message,
        status: status ?? _status,
        statuscode: statuscode ?? _statuscode,
        data: data ?? _data,
      );

  String? get message => _message;

  String? get status => _status;

  num? get statuscode => _statuscode;

  Data? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    map['status'] = _status;
    map['statuscode'] = _statuscode;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }
}

/// user : {"driverID":65,"name":"SUBHASH 1601","phone":"9625674548","license_number":"UP2220110013267","license_image":null}
/// token : "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwczovL3NoaXByaWRlci5ldGZiZXRhLmluL2FwaS92ZXJpZnktb3RwIiwiaWF0IjoxNzI4OTI4NzYxLCJleHAiOjE3Mjg5MzIzNjEsIm5iZiI6MTcyODkyODc2MSwianRpIjoiQ2ZUSTFqQVpRZUN5YmpheiIsInN1YiI6IjY1IiwicHJ2IjoiOTE5YzMyNmQ0M2FiMTUxOWE4YmEzYjg1ODZiNjg3NTJlOGM4MzgwNyJ9.u9_LNUF8U_wNqsz2kW3f8_fZftWX2lPEprA_QPC837I"

class Data {
  Data({
    User? user,
    String? token,
  }) {
    _user = user;
    _token = token;
  }

  Data.fromJson(dynamic json) {
    _user = json['user'] != null ? User.fromJson(json['user']) : null;
    _token = json['token'];
  }

  User? _user;
  String? _token;

  Data copyWith({
    User? user,
    String? token,
  }) =>
      Data(
        user: user ?? _user,
        token: token ?? _token,
      );

  User? get user => _user;

  String? get token => _token;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_user != null) {
      map['user'] = _user?.toJson();
    }
    map['token'] = _token;
    return map;
  }
}

/// driverID : 65
/// name : "SUBHASH 1601"
/// phone : "9625674548"
/// license_number : "UP2220110013267"
/// license_image : null

class User {
  User({
    num? userId,
    String? email,
    String? usertype,
    num? driverID,
    String? name,
    String? phone,
    String? branchId,
    String? branchName,
    String? licenseNumber,
    dynamic licenseImage,
  }) {
    _userId = userId;
    _email = email;
    _usertype = usertype;
    _driverID = driverID;
    _name = name;
    _phone = phone;
    _branchId = branchId;
    _branchName = branchName;
    _licenseNumber = licenseNumber;
    _licenseImage = licenseImage;
  }

  User.fromJson(dynamic json) {
    _userId = json['userId'] ?? 0;
    _email = json['email'] ?? "";
    _usertype = json['usertype'] ?? "";
    _driverID = json['driverID'] ?? 0;
    _name = json['name'] ?? "";
    _phone = json['phone'] ?? "";
    _branchId = json['branchId'] ?? "";
    _branchName = json['branchName'] ?? "";
    _licenseNumber = json['license_number'] ?? "";
    _licenseImage = json['license_image'] ?? "";
  }

  num? _userId;
  String? _email;
  String? _usertype;
  num? _driverID;
  String? _name;
  String? _phone;
  String? _branchId;
  String? _branchName;
  String? _licenseNumber;
  dynamic _licenseImage;

  User copyWith({
    num? userId,
    String? email,
    String? usertype,
    num? driverID,
    String? name,
    String? phone,
    String? branchId,
    String? branchName,
    String? licenseNumber,
    dynamic licenseImage,
  }) =>
      User(
        userId: userId ?? _userId,
        email: email ?? _email,
        usertype: usertype ?? _usertype,
        driverID: driverID ?? _driverID,
        name: name ?? _name,
        phone: phone ?? _phone,
        branchId: branchId ?? _branchId,
        branchName: branchName ?? _branchName,
        licenseNumber: licenseNumber ?? _licenseNumber,
        licenseImage: licenseImage ?? _licenseImage,
      );

  num? get userId => _userId;
  num? get driverID => _driverID;

  String? get email => _email;
  String? get name => _name;
  String? get usertype => _usertype;

  String? get phone => _phone;
  String? get branchId => _branchId;
  String? get branchName => _branchName;
  String? get licenseNumber => _licenseNumber;


  dynamic get licenseImage => _licenseImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = _userId;
    map['email'] = _email;
    map['usertype'] = _usertype;
    map['driverID'] = _driverID;
    map['name'] = _name;
    map['phone'] = _phone;
    map['branchId'] = _branchId;
    map['branchName'] = _branchName;
    map['license_number'] = _licenseNumber;
    map['license_image'] = _licenseImage;
    return map;
  }
}
