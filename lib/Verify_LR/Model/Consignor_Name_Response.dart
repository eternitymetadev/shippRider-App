/// message : "consignor list fetched successfully"
/// status : "success"
/// statuscode : 200
/// data : [{"id":390,"nick_name":"BHAGWATI BEEJ BHANDAR-DABWALI"},{"id":391,"nick_name":"PREM ENTERPRISES"},{"id":392,"nick_name":"SWAL CORPORATION LIMITED-HISSAR"},{"id":470,"nick_name":"RAMA PESTICIDES"},{"id":471,"nick_name":"NANDI AGRO SEEDS"},{"id":583,"nick_name":"KARNAL TRADERS"},{"id":599,"nick_name":"RICON AGRO CHEMICALS"},{"id":611,"nick_name":"NARINDER KUMAR SAT PAL"},{"id":612,"nick_name":"NAVEEN ENTERPRISES"},{"id":619,"nick_name":"HARI RAM & COMPANY"},{"id":678,"nick_name":"SANYAM TRADERS"},{"id":680,"nick_name":"BAWA AGRO SALES"},{"id":726,"nick_name":"INDO JAPAN CROP SCIENCE INDIA-AMBALA"},{"id":729,"nick_name":"MANGAT RAM & SONS-KARNAL"},{"id":731,"nick_name":"SARAL CROP PROTECTION"},{"id":749,"nick_name":"HISAR BHEEJ FARM"},{"id":770,"nick_name":"VARDHMAN TRADING CO."},{"id":811,"nick_name":"KISAN KHAD STORE, YAMUNA NAGAR"},{"id":845,"nick_name":"OM FERTILIZERS"},{"id":859,"nick_name":"SHREE BALAJI TRADING COMPANY"},{"id":876,"nick_name":"NEPTUNE FAIRDEAL PRODUCTS PRIVATE LIMITED"},{"id":1002,"nick_name":"M/S. K.SACHDEVA KHAD BHANDAR"},{"id":1003,"nick_name":"GOYAT PESTICIDES AND SEEDS"},{"id":1007,"nick_name":"BABA KHAD BHANDAR-BARANA"},{"id":1021,"nick_name":"RAJAT FERTILIZERS"},{"id":1031,"nick_name":"AMIT FERTILIZERS-KARNAL"},{"id":1038,"nick_name":"RAJU SEEDS AND FERTILIZERS"},{"id":1080,"nick_name":"SATNAM TRADERS"},{"id":1087,"nick_name":"PUNEET BEEJ BHANDAR"},{"id":1088,"nick_name":"AJANTA TRADERS"},{"id":1093,"nick_name":"M/S RAWAL KISSAN SEWA KENDER"},{"id":1094,"nick_name":"BAKHTAWER MAL KULDEEP KUMAR"},{"id":1153,"nick_name":"GPC AGROCHEMICALS PRIVATE LIMITED"},{"id":1274,"nick_name":"PUNJAB BEEJ BHANDAR-SAMALKHA"},{"id":1344,"nick_name":"NIHON AGRISCIENCE PRIVATE LIMITED-SAFIDON"}]

class ConsignorNameResponse {
  ConsignorNameResponse({
      String? message, 
      String? status, 
      num? statuscode, 
      List<Data>? data,}){
    _message = message;
    _status = status;
    _statuscode = statuscode;
    _data = data;
}

  ConsignorNameResponse.fromJson(dynamic json) {
    _message = json['message'];
    _status = json['status'];
    _statuscode = json['statuscode'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Data.fromJson(v));
      });
    }
  }
  String? _message;
  String? _status;
  num? _statuscode;
  List<Data>? _data;
ConsignorNameResponse copyWith({  String? message,
  String? status,
  num? statuscode,
  List<Data>? data,
}) => ConsignorNameResponse(  message: message ?? _message,
  status: status ?? _status,
  statuscode: statuscode ?? _statuscode,
  data: data ?? _data,
);
  String? get message => _message;
  String? get status => _status;
  num? get statuscode => _statuscode;
  List<Data>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    map['status'] = _status;
    map['statuscode'] = _statuscode;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 390
/// nick_name : "BHAGWATI BEEJ BHANDAR-DABWALI"

class Data {
  Data({
      num? id, 
      String? nickName,}){
    _id = id;
    _nickName = nickName;
}

  Data.fromJson(dynamic json) {
    _id = json['id'];
    _nickName = json['nick_name'];
  }
  num? _id;
  String? _nickName;
Data copyWith({  num? id,
  String? nickName,
}) => Data(  id: id ?? _id,
  nickName: nickName ?? _nickName,
);
  num? get id => _id;
  String? get nickName => _nickName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['nick_name'] = _nickName;
    return map;
  }

}