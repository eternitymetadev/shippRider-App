/// message : "Driver task fetched"
/// status : "success"
/// statuscode : 200
/// data : [{"prs_id":22493,"drivertask_id":34738,"drivertask_taskid":"3834719","drivertask_createdat":"2025-09-18 10:23:26","drivertask_expectedbox":4,"drivertask_invoice":2,"consigner_id":226,"consigner_nickname":"SWAL CORPORATION LIMITED LUDHIANA","consigner_gstnumber":"03AAFCS9111A1ZZ","consigner_phone":"7814039078","consigner_address1":"C/o Balraj Complex,","consigner_address2":"CFA Agency : Lovely Enterprises","consigner_address3":"Ludhiana To Malerkotla Road,, Behind Taj Resort, Village Sarinh,,","consigner_address4":null,"consigner_city":"Village Sarinh","consigner_district":"LUDHIANA","consigner_postalcode":"141116","driver_id":18633,"driver_name":"Sahil chauhan","driver_phone":"8988386435"}]

class DriverTaskResponse {
  DriverTaskResponse({
      String? message, 
      String? status, 
      int? statuscode, 
      List<Data>? data,}){
    _message = message;
    _status = status;
    _statuscode = statuscode;
    _data = data;
}

  DriverTaskResponse.fromJson(dynamic json) {
    _message = json['message'];
    _status = json['status'];
    _statuscode = json['statuscode'];
    if (json['data'] is List) {
      _data = (json['data'] as List)
          .map((v) => Data.fromJson(v))
          .toList();
    } else {
      _data = []; // fallback for {} or null
    }
  }
  String? _message;
  String? _status;
  int? _statuscode;
  List<Data>? _data;
DriverTaskResponse copyWith({  String? message,
  String? status,
  int? statuscode,
  List<Data>? data,
}) => DriverTaskResponse(  message: message ?? _message,
  status: status ?? _status,
  statuscode: statuscode ?? _statuscode,
  data: data ?? _data,
);
  String? get message => _message;
  String? get status => _status;
  int? get statuscode => _statuscode;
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

/// prs_id : 22493
/// drivertask_id : 34738
/// drivertask_taskid : "3834719"
/// drivertask_createdat : "2025-09-18 10:23:26"
/// drivertask_expectedbox : 4
/// drivertask_invoice : 2
/// consigner_id : 226
/// consigner_nickname : "SWAL CORPORATION LIMITED LUDHIANA"
/// consigner_gstnumber : "03AAFCS9111A1ZZ"
/// consigner_phone : "7814039078"
/// consigner_address1 : "C/o Balraj Complex,"
/// consigner_address2 : "CFA Agency : Lovely Enterprises"
/// consigner_address3 : "Ludhiana To Malerkotla Road,, Behind Taj Resort, Village Sarinh,,"
/// consigner_address4 : null
/// consigner_city : "Village Sarinh"
/// consigner_district : "LUDHIANA"
/// consigner_postalcode : "141116"
/// driver_id : 18633
/// driver_name : "Sahil chauhan"
/// driver_phone : "8988386435"

class Data {
  Data({
      int? prsId, 
      int? drivertaskId, 
      String? drivertaskTaskid, 
      String? drivertaskCreatedat, 
      int? drivertaskExpectedbox, 
      int? drivertask_actualbox,
      int? drivertask_actualinvoice,
      int? drivertaskInvoice,
      int? drivertask_status,
      int? consignerId,
      String? consignerNickname, 
      String? consignerGstnumber, 
      String? consignerPhone, 
      String? consignerAddress1, 
      String? consignerAddress2, 
      String? consignerAddress3, 
      dynamic consignerAddress4, 
      String? consignerCity, 
      String? consignerDistrict, 
      String? consignerPostalcode, 
      int? driverId, 
      String? driverName, 
      String? driverPhone,}){
    _prsId = prsId;
    _drivertaskId = drivertaskId;
    _drivertaskTaskid = drivertaskTaskid;
    _drivertaskCreatedat = drivertaskCreatedat;
    _drivertaskExpectedbox = drivertaskExpectedbox;
    _drivertask_actualbox = drivertask_actualbox;
    _drivertask_actualinvoice = drivertask_actualinvoice;
    _drivertaskInvoice = drivertaskInvoice;
    _drivertask_status = drivertask_status;
    _consignerId = consignerId;
    _consignerNickname = consignerNickname;
    _consignerGstnumber = consignerGstnumber;
    _consignerPhone = consignerPhone;
    _consignerAddress1 = consignerAddress1;
    _consignerAddress2 = consignerAddress2;
    _consignerAddress3 = consignerAddress3;
    _consignerAddress4 = consignerAddress4;
    _consignerCity = consignerCity;
    _consignerDistrict = consignerDistrict;
    _consignerPostalcode = consignerPostalcode;
    _driverId = driverId;
    _driverName = driverName;
    _driverPhone = driverPhone;
}

  Data.fromJson(dynamic json) {
    _prsId = json['prs_id']??0;
    _drivertaskId = json['drivertask_id']??0;
    _drivertaskTaskid = json['drivertask_taskid']??"";
    _drivertaskCreatedat = json['drivertask_createdat']??"";
    _drivertaskExpectedbox = json['drivertask_expectedbox']??0;
    _drivertask_actualbox = json['drivertask_actualbox']??0;
    _drivertask_actualinvoice = json['drivertask_actualinvoice']??0;
    _drivertaskInvoice = json['drivertask_invoice']??0;
    _drivertask_status = json['drivertask_status']??0;
    _consignerId = json['consigner_id']??0;
    _consignerNickname = json['consigner_nickname']??'';
    _consignerGstnumber = json['consigner_gstnumber']??'';
    _consignerPhone = json['consigner_phone']??"";
    _consignerAddress1 = json['consigner_address1']??"";
    _consignerAddress2 = json['consigner_address2']??"";
    _consignerAddress3 = json['consigner_address3']??"";
    _consignerAddress4 = json['consigner_address4']??"";
    _consignerCity = json['consigner_city']??"";
    _consignerDistrict = json['consigner_district']??"";
    _consignerPostalcode = json['consigner_postalcode']??"";
    _driverId = json['driver_id']??0;
    _driverName = json['driver_name']??"";
    _driverPhone = json['driver_phone']??"";
  }
  int? _prsId;
  int? _drivertaskId;
  String? _drivertaskTaskid;
  String? _drivertaskCreatedat;
  int? _drivertaskExpectedbox;
  int? _drivertask_actualbox;
  int? _drivertask_actualinvoice;
  int? _drivertaskInvoice;
  int? _drivertask_status;
  int? _consignerId;
  String? _consignerNickname;
  String? _consignerGstnumber;
  String? _consignerPhone;
  String? _consignerAddress1;
  String? _consignerAddress2;
  String? _consignerAddress3;
  dynamic _consignerAddress4;
  String? _consignerCity;
  String? _consignerDistrict;
  String? _consignerPostalcode;
  int? _driverId;
  String? _driverName;
  String? _driverPhone;
Data copyWith({  int? prsId,
  int? drivertaskId,
  String? drivertaskTaskid,
  String? drivertaskCreatedat,
  int? drivertaskExpectedbox,
  int? drivertask_actualbox,
  int? drivertask_actualinvoice,
  int? drivertaskInvoice,
  int? drivertask_status,
  int? consignerId,
  String? consignerNickname,
  String? consignerGstnumber,
  String? consignerPhone,
  String? consignerAddress1,
  String? consignerAddress2,
  String? consignerAddress3,
  dynamic consignerAddress4,
  String? consignerCity,
  String? consignerDistrict,
  String? consignerPostalcode,
  int? driverId,
  String? driverName,
  String? driverPhone,
}) => Data(  prsId: prsId ?? _prsId,
  drivertaskId: drivertaskId ?? _drivertaskId,
  drivertaskTaskid: drivertaskTaskid ?? _drivertaskTaskid,
  drivertaskCreatedat: drivertaskCreatedat ?? _drivertaskCreatedat,
  drivertaskExpectedbox: drivertaskExpectedbox ?? _drivertaskExpectedbox,
  drivertask_actualbox: drivertask_actualbox ?? _drivertask_actualbox,
  drivertask_actualinvoice: drivertask_actualinvoice ?? _drivertask_actualinvoice,
  drivertaskInvoice: drivertaskInvoice ?? _drivertaskInvoice,
  drivertask_status: drivertask_status ?? _drivertask_status,
  consignerId: consignerId ?? _consignerId,
  consignerNickname: consignerNickname ?? _consignerNickname,
  consignerGstnumber: consignerGstnumber ?? _consignerGstnumber,
  consignerPhone: consignerPhone ?? _consignerPhone,
  consignerAddress1: consignerAddress1 ?? _consignerAddress1,
  consignerAddress2: consignerAddress2 ?? _consignerAddress2,
  consignerAddress3: consignerAddress3 ?? _consignerAddress3,
  consignerAddress4: consignerAddress4 ?? _consignerAddress4,
  consignerCity: consignerCity ?? _consignerCity,
  consignerDistrict: consignerDistrict ?? _consignerDistrict,
  consignerPostalcode: consignerPostalcode ?? _consignerPostalcode,
  driverId: driverId ?? _driverId,
  driverName: driverName ?? _driverName,
  driverPhone: driverPhone ?? _driverPhone,
);
  int? get prsId => _prsId;
  int? get drivertaskId => _drivertaskId;
  String? get drivertaskTaskid => _drivertaskTaskid;
  String? get drivertaskCreatedat => _drivertaskCreatedat;
  int? get drivertaskExpectedbox => _drivertaskExpectedbox;
  int? get drivertask_actualbox => _drivertask_actualbox;
  int? get drivertask_actualinvoice => _drivertask_actualinvoice;
  int? get drivertaskInvoice => _drivertaskInvoice;
  int? get drivertask_status => _drivertask_status;
  int? get consignerId => _consignerId;
  String? get consignerNickname => _consignerNickname;
  String? get consignerGstnumber => _consignerGstnumber;
  String? get consignerPhone => _consignerPhone;
  String? get consignerAddress1 => _consignerAddress1;
  String? get consignerAddress2 => _consignerAddress2;
  String? get consignerAddress3 => _consignerAddress3;
  dynamic get consignerAddress4 => _consignerAddress4;
  String? get consignerCity => _consignerCity;
  String? get consignerDistrict => _consignerDistrict;
  String? get consignerPostalcode => _consignerPostalcode;
  int? get driverId => _driverId;
  String? get driverName => _driverName;
  String? get driverPhone => _driverPhone;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['prs_id'] = _prsId;
    map['drivertask_id'] = _drivertaskId;
    map['drivertask_taskid'] = _drivertaskTaskid;
    map['drivertask_createdat'] = _drivertaskCreatedat;
    map['drivertask_expectedbox'] = _drivertaskExpectedbox;
    map['drivertask_actualbox'] = _drivertask_actualbox;
    map['drivertask_actualinvoice'] = _drivertask_actualinvoice;
    map['drivertask_invoice'] = _drivertaskInvoice;
    map['drivertask_status'] = _drivertask_status;
    map['consigner_id'] = _consignerId;
    map['consigner_nickname'] = _consignerNickname;
    map['consigner_gstnumber'] = _consignerGstnumber;
    map['consigner_phone'] = _consignerPhone;
    map['consigner_address1'] = _consignerAddress1;
    map['consigner_address2'] = _consignerAddress2;
    map['consigner_address3'] = _consignerAddress3;
    map['consigner_address4'] = _consignerAddress4;
    map['consigner_city'] = _consignerCity;
    map['consigner_district'] = _consignerDistrict;
    map['consigner_postalcode'] = _consignerPostalcode;
    map['driver_id'] = _driverId;
    map['driver_name'] = _driverName;
    map['driver_phone'] = _driverPhone;
    return map;
  }

}