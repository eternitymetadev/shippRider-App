/// success : true
/// message : "Driver task request accepted"
/// data : {"id":32220,"task_id":"3832201","prs_id":"21223","prsconsigner_id":"1331","prs_date":"2025-08-04","pickup_date":"2025-08-04","actual_box":"4","expected_box":null,"actual_invoice":null,"expected_invoice":null,"status":3,"created_at":"2025-08-04T11:09:49.000000Z","updated_at":"2025-09-18T14:29:04.000000Z"}

class AcceptBoxesResponse {
  AcceptBoxesResponse({
      bool? success, 
      int? statuscode,
      String? message,
      Data? data,}){
    _success = success;
    _statuscode = statuscode;
    _message = message;
    _data = data;
}

  AcceptBoxesResponse.fromJson(dynamic json) {
    _success = json['success'];
    _statuscode = json['statuscode'];
    _message = json['message'];
    //_data = json['data'] != null ? Data.fromJson(json['data']) : null;
    if (json['data'] is Map && (json['data'] as Map).isNotEmpty) {
      _data = Data.fromJson(json['data']);
    } else {
      _data = null;
    }

  }
  bool? _success;
  int? _statuscode;
  String? _message;
  Data? _data;
AcceptBoxesResponse copyWith({  bool? success,
  int? statuscode,
  String? message,
  Data? data,
}) => AcceptBoxesResponse(  success: success ?? _success,
  message: message ?? _message,
  statuscode: statuscode ?? _statuscode,
  data: data ?? _data,
);
  bool? get success => _success;
  int? get statuscode => _statuscode;
  String? get message => _message;
  Data? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['statuscode'] = _statuscode;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }

}

/// id : 32220
/// task_id : "3832201"
/// prs_id : "21223"
/// prsconsigner_id : "1331"
/// prs_date : "2025-08-04"
/// pickup_date : "2025-08-04"
/// actual_box : "4"
/// expected_box : null
/// actual_invoice : null
/// expected_invoice : null
/// status : 3
/// created_at : "2025-08-04T11:09:49.000000Z"
/// updated_at : "2025-09-18T14:29:04.000000Z"

class Data {
  Data({
      num? id, 
      String? taskId, 
      String? prsId, 
      String? prsconsignerId, 
      String? prsDate, 
      String? pickupDate, 
      String? actualBox, 
      dynamic expectedBox, 
      dynamic actualInvoice, 
      dynamic expectedInvoice, 
      num? status, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _taskId = taskId;
    _prsId = prsId;
    _prsconsignerId = prsconsignerId;
    _prsDate = prsDate;
    _pickupDate = pickupDate;
    _actualBox = actualBox;
    _expectedBox = expectedBox;
    _actualInvoice = actualInvoice;
    _expectedInvoice = expectedInvoice;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  Data.fromJson(dynamic json) {
    _id = json['id'];
    _taskId = json['task_id'];
    _prsId = json['prs_id'];
    _prsconsignerId = json['prsconsigner_id'];
    _prsDate = json['prs_date'];
    _pickupDate = json['pickup_date'];
    _actualBox = json['actual_box'];
    _expectedBox = json['expected_box'];
    _actualInvoice = json['actual_invoice'];
    _expectedInvoice = json['expected_invoice'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _taskId;
  String? _prsId;
  String? _prsconsignerId;
  String? _prsDate;
  String? _pickupDate;
  String? _actualBox;
  dynamic _expectedBox;
  dynamic _actualInvoice;
  dynamic _expectedInvoice;
  num? _status;
  String? _createdAt;
  String? _updatedAt;
Data copyWith({  num? id,
  String? taskId,
  String? prsId,
  String? prsconsignerId,
  String? prsDate,
  String? pickupDate,
  String? actualBox,
  dynamic expectedBox,
  dynamic actualInvoice,
  dynamic expectedInvoice,
  num? status,
  String? createdAt,
  String? updatedAt,
}) => Data(  id: id ?? _id,
  taskId: taskId ?? _taskId,
  prsId: prsId ?? _prsId,
  prsconsignerId: prsconsignerId ?? _prsconsignerId,
  prsDate: prsDate ?? _prsDate,
  pickupDate: pickupDate ?? _pickupDate,
  actualBox: actualBox ?? _actualBox,
  expectedBox: expectedBox ?? _expectedBox,
  actualInvoice: actualInvoice ?? _actualInvoice,
  expectedInvoice: expectedInvoice ?? _expectedInvoice,
  status: status ?? _status,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
);
  num? get id => _id;
  String? get taskId => _taskId;
  String? get prsId => _prsId;
  String? get prsconsignerId => _prsconsignerId;
  String? get prsDate => _prsDate;
  String? get pickupDate => _pickupDate;
  String? get actualBox => _actualBox;
  dynamic get expectedBox => _expectedBox;
  dynamic get actualInvoice => _actualInvoice;
  dynamic get expectedInvoice => _expectedInvoice;
  num? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['task_id'] = _taskId;
    map['prs_id'] = _prsId;
    map['prsconsigner_id'] = _prsconsignerId;
    map['prs_date'] = _prsDate;
    map['pickup_date'] = _pickupDate;
    map['actual_box'] = _actualBox;
    map['expected_box'] = _expectedBox;
    map['actual_invoice'] = _actualInvoice;
    map['expected_invoice'] = _expectedInvoice;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}