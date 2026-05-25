/// message : "LR number verified successfully."
/// status : "success"
/// statuscode : 200
/// data : {"consinment_date":"2024-09-26","quantity":"2","weight":"20","vehicle_no":"UP20BT1601","driver_name":"SUBHASH 1601","client":"Nurture Bareilly","conginee":"AYANSH FERTILIZERS,GURELA (KHERI)","conginee_address":"GRAM GURELA MOHAMMADI KHERI","consignee_district":"KHERI","consignee_pincode":"262804","consignee_contact":"8769876987"}

class VerifyLrResponse {
  VerifyLrResponse({
    String? message,
    String? status,
    num? statuscode,
    Data? data,}){
    _message = message;
    _status = status;
    _statuscode = statuscode;
    _data = data;
  }

  VerifyLrResponse.fromJson(dynamic json) {
    _message = json['message'];
    _status = json['status'];
    _statuscode = json['statuscode'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  String? _message;
  String? _status;
  num? _statuscode;
  Data? _data;
  VerifyLrResponse copyWith({  String? message,
    String? status,
    num? statuscode,
    Data? data,
  }) => VerifyLrResponse(  message: message ?? _message,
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

/// consinment_date : "2024-09-26"
/// quantity : "2"
/// weight : "20"
/// vehicle_no : "UP20BT1601"
/// driver_name : "SUBHASH 1601"
/// client : "Nurture Bareilly"
/// conginee : "AYANSH FERTILIZERS,GURELA (KHERI)"
/// conginee_address : "GRAM GURELA MOHAMMADI KHERI"
/// consignee_district : "KHERI"
/// consignee_pincode : "262804"
/// consignee_contact : "8769876987"

class Data {
  Data({
    String? consinmentDate,
    num? consinment_no,
    String? quantity,
    String? weight,
    String? vehicleNo,
    String? driverName,
    String? client,
    String? conginee,
    String? congineeAddress,
    String? consigneeDistrict,
    String? consigneePincode,
    String? is_sale_return,
    String? delivery_date,
    String? consigneeContact,
    String? consignorContact,}){
    _consinmentDate = consinmentDate;
    _consinment_no = consinment_no;
    _quantity = quantity;
    _weight = weight;
    _vehicleNo = vehicleNo;
    _driverName = driverName;
    _client = client;
    _conginee = conginee;
    _congineeAddress = congineeAddress;
    _consigneeDistrict = consigneeDistrict;
    _consigneePincode = consigneePincode;
    _is_sale_return = is_sale_return;
    _delivery_date = delivery_date;
    _consigneeContact = consigneeContact;
    _consignorContact = consignorContact;
  }

  Data.fromJson(dynamic json) {
    _consinmentDate = json['consinment_date']??"";
    _consinment_no = json['consinment_no']??0;
    _quantity = json['quantity']??"";
    _weight = json['weight']??"";
    _vehicleNo = json['vehicle_no']??"";
    _driverName = json['driver_name']??"";
    _client = json['client']??"";
    _conginee = json['conginee']??"";
    _congineeAddress = json['conginee_address']??"";
    _consigneeDistrict = json['consignee_district']??"";
    _consigneePincode = json['consignee_pincode']??"";
    _is_sale_return = json['is_sale_return']??"";
    _delivery_date = json['delivery_date']??"";
    _consigneeContact = json['consignee_contact']??"";
    _consignorContact = json['consignor_contact']??"";
  }
  String? _consinmentDate;
  num? _consinment_no;
  String? _quantity;
  String? _weight;
  String? _vehicleNo;
  String? _driverName;
  String? _client;
  String? _conginee;
  String? _congineeAddress;
  String? _consigneeDistrict;
  String? _consigneePincode;
  String? _is_sale_return;
  String? _delivery_date;
  String? _consigneeContact;
  String? _consignorContact;
  Data copyWith({  String? consinmentDate,
    num? consinment_no,
    String? quantity,
    String? weight,
    String? vehicleNo,
    String? driverName,
    String? client,
    String? conginee,
    String? congineeAddress,
    String? consigneeDistrict,
    String? consigneePincode,
    String? is_sale_return,
    String? delivery_date,
    String? consigneeContact,
    String? consignorContact,
  }) => Data(  consinmentDate: consinmentDate ?? _consinmentDate,
    consinment_no: consinment_no ?? _consinment_no,
    quantity: quantity ?? _quantity,
    weight: weight ?? _weight,
    vehicleNo: vehicleNo ?? _vehicleNo,
    driverName: driverName ?? _driverName,
    client: client ?? _client,
    conginee: conginee ?? _conginee,
    congineeAddress: congineeAddress ?? _congineeAddress,
    consigneeDistrict: consigneeDistrict ?? _consigneeDistrict,
    consigneePincode: consigneePincode ?? _consigneePincode,
    is_sale_return: is_sale_return ?? _is_sale_return,
    delivery_date: delivery_date ?? _delivery_date,
    consigneeContact: consigneeContact ?? _consigneeContact,
    consignorContact: consignorContact ?? _consignorContact,
  );
  String? get consinmentDate => _consinmentDate;
  num? get consinment_no => _consinment_no;
  String? get quantity => _quantity;
  String? get weight => _weight;
  String? get vehicleNo => _vehicleNo;
  String? get driverName => _driverName;
  String? get client => _client;
  String? get conginee => _conginee;
  String? get congineeAddress => _congineeAddress;
  String? get consigneeDistrict => _consigneeDistrict;
  String? get consigneePincode => _consigneePincode;
  String? get is_sale_return => _is_sale_return;
  String? get delivery_date => _delivery_date;
  String? get consigneeContact => _consigneeContact;
  String? get consignorContact => _consignorContact;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['consinment_date'] = _consinmentDate;
    map['consinment_no'] = _consinment_no;
    map['quantity'] = _quantity;
    map['weight'] = _weight;
    map['vehicle_no'] = _vehicleNo;
    map['driver_name'] = _driverName;
    map['client'] = _client;
    map['conginee'] = _conginee;
    map['conginee_address'] = _congineeAddress;
    map['consignee_district'] = _consigneeDistrict;
    map['consignee_pincode'] = _consigneePincode;
    map['is_sale_return'] = _is_sale_return;
    map['delivery_date'] = _delivery_date;
    map['consignee_contact'] = _consigneeContact;
    map['consignor_contact'] = _consignorContact;
    return map;
  }

}