/// message : "Unauthorized"
/// statuscode : 401
/// status : "error"
/// user : {"id":619,"ax_id":"FAGMA-01761","iag_code":null,"pfu":"MA4","name":"RAMNATH KUMAR","designation":"Market Development Officer","employee_id":"03904","grade":"Unit - 4","type":"Employee","location":"Kishanganj","hq_state":"BIHAR","territory":"BR  JH","team":"MIT","telephone_no":"6206149098","date_of_joining":"01-Jun-2021","last_working_date":"15-Jul-2024","category":"FIELD","date_of_birth":"01-Jan-1973","education_qualification":"O","gender":"Male","marital_status":"Married","official_email_id":"mdo.kishanganj@frontieragrotech.com","personal_email_id":"ramnathk81@gmail.com","uan_number":"101398306989","esic_status":"Yes","esic_no":"4216316666","compliance_branch":"FAPL - PATNA","department":"MARKETING","pan":"HRPPK6634F","aadhar_number":"638992985307","account_number":"2241625526","address_1":"Village Baswari PO Paigambarpur","address_2":"Tehsil Singhwara","address_3":"","address_district":"Darbhanga","address_state":"Bihar","address_pin_code":"847106","beneficiary_name":"RAMNATH KUMAR","ifsc":"CBIN0281707","bank_name":"CENTRAL BANK OF INDIA","branch_name":"SINGHWARA","account_base_type":"Primary","transfer_type":"NEFT","account_type":"Saving","status":"Blocked","is_blockedmail":null,"spine_update_id":null,"spine_update_date":null,"otp":"1234","otp_sent_time":"2023-10-05 12:37:26","last_ip":"157.35.61.33","sms_api_response":"Done","created_at":"2022-11-21T07:16:20.000000Z","updated_at":"2024-08-13T19:31:29.000000Z","otp_expires_at":"2024-08-13 19:41:29"}

class ProfileResponse {
  ProfileResponse({
      String? message, 
      num? statuscode, 
      String? status, 
      User? user,}){
    _message = message;
    _statuscode = statuscode;
    _status = status;
    _user = user;
}

  ProfileResponse.fromJson(dynamic json) {
    _message = json['message'];
    _statuscode = json['statuscode']??0;
    _status = json['status'];
    _user = json['user'] != null ? User.fromJson(json['user']) : null;
  }
  String? _message;
  num? _statuscode;
  String? _status;
  User? _user;
ProfileResponse copyWith({  String? message,
  num? statuscode,
  String? status,
  User? user,
}) => ProfileResponse(  message: message ?? _message,
  statuscode: statuscode ?? _statuscode,
  status: status ?? _status,
  user: user ?? _user,
);
  String? get message => _message;
  num? get statuscode => _statuscode;
  String? get status => _status;
  User? get user => _user;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    map['statuscode'] = _statuscode;
    map['status'] = _status;
    if (_user != null) {
      map['user'] = _user?.toJson();
    }
    return map;
  }

}

/// id : 619
/// ax_id : "FAGMA-01761"
/// iag_code : null
/// pfu : "MA4"
/// name : "RAMNATH KUMAR"
/// designation : "Market Development Officer"
/// employee_id : "03904"
/// grade : "Unit - 4"
/// type : "Employee"
/// location : "Kishanganj"
/// hq_state : "BIHAR"
/// territory : "BR  JH"
/// team : "MIT"
/// telephone_no : "6206149098"
/// date_of_joining : "01-Jun-2021"
/// last_working_date : "15-Jul-2024"
/// category : "FIELD"
/// date_of_birth : "01-Jan-1973"
/// education_qualification : "O"
/// gender : "Male"
/// marital_status : "Married"
/// official_email_id : "mdo.kishanganj@frontieragrotech.com"
/// personal_email_id : "ramnathk81@gmail.com"
/// uan_number : "101398306989"
/// esic_status : "Yes"
/// esic_no : "4216316666"
/// compliance_branch : "FAPL - PATNA"
/// department : "MARKETING"
/// pan : "HRPPK6634F"
/// aadhar_number : "638992985307"
/// account_number : "2241625526"
/// address_1 : "Village Baswari PO Paigambarpur"
/// address_2 : "Tehsil Singhwara"
/// address_3 : ""
/// address_district : "Darbhanga"
/// address_state : "Bihar"
/// address_pin_code : "847106"
/// beneficiary_name : "RAMNATH KUMAR"
/// ifsc : "CBIN0281707"
/// bank_name : "CENTRAL BANK OF INDIA"
/// branch_name : "SINGHWARA"
/// account_base_type : "Primary"
/// transfer_type : "NEFT"
/// account_type : "Saving"
/// status : "Blocked"
/// is_blockedmail : null
/// spine_update_id : null
/// spine_update_date : null
/// otp : "1234"
/// otp_sent_time : "2023-10-05 12:37:26"
/// last_ip : "157.35.61.33"
/// sms_api_response : "Done"
/// created_at : "2022-11-21T07:16:20.000000Z"
/// updated_at : "2024-08-13T19:31:29.000000Z"
/// otp_expires_at : "2024-08-13 19:41:29"

class User {
  User({
      num? id, 
      String? axId, 
      dynamic iagCode, 
      String? pfu, 
      String? name, 
      String? designation, 
      String? employeeId, 
      String? grade, 
      String? type, 
      String? location, 
      String? hqState, 
      String? territory, 
      String? team, 
      String? telephoneNo, 
      String? dateOfJoining, 
      String? lastWorkingDate, 
      String? category, 
      String? dateOfBirth, 
      String? educationQualification, 
      String? gender, 
      String? maritalStatus, 
      String? officialEmailId, 
      String? personalEmailId, 
      String? uanNumber, 
      String? esicStatus, 
      String? esicNo, 
      String? complianceBranch, 
      String? department, 
      String? pan, 
      String? aadharNumber, 
      String? accountNumber, 
      String? address1, 
      String? address2, 
      String? address3, 
      String? addressDistrict, 
      String? addressState, 
      String? addressPinCode, 
      String? beneficiaryName, 
      String? ifsc, 
      String? bankName, 
      String? branchName, 
      String? accountBaseType, 
      String? transferType, 
      String? accountType, 
      String? status, 
      dynamic isBlockedmail, 
      dynamic spineUpdateId, 
      dynamic spineUpdateDate, 
      String? otp, 
      String? otpSentTime, 
      String? lastIp, 
      String? smsApiResponse, 
      String? createdAt, 
      String? updatedAt, 
      String? otpExpiresAt,}){
    _id = id;
    _axId = axId;
    _iagCode = iagCode;
    _pfu = pfu;
    _name = name;
    _designation = designation;
    _employeeId = employeeId;
    _grade = grade;
    _type = type;
    _location = location;
    _hqState = hqState;
    _territory = territory;
    _team = team;
    _telephoneNo = telephoneNo;
    _dateOfJoining = dateOfJoining;
    _lastWorkingDate = lastWorkingDate;
    _category = category;
    _dateOfBirth = dateOfBirth;
    _educationQualification = educationQualification;
    _gender = gender;
    _maritalStatus = maritalStatus;
    _officialEmailId = officialEmailId;
    _personalEmailId = personalEmailId;
    _uanNumber = uanNumber;
    _esicStatus = esicStatus;
    _esicNo = esicNo;
    _complianceBranch = complianceBranch;
    _department = department;
    _pan = pan;
    _aadharNumber = aadharNumber;
    _accountNumber = accountNumber;
    _address1 = address1;
    _address2 = address2;
    _address3 = address3;
    _addressDistrict = addressDistrict;
    _addressState = addressState;
    _addressPinCode = addressPinCode;
    _beneficiaryName = beneficiaryName;
    _ifsc = ifsc;
    _bankName = bankName;
    _branchName = branchName;
    _accountBaseType = accountBaseType;
    _transferType = transferType;
    _accountType = accountType;
    _status = status;
    _isBlockedmail = isBlockedmail;
    _spineUpdateId = spineUpdateId;
    _spineUpdateDate = spineUpdateDate;
    _otp = otp;
    _otpSentTime = otpSentTime;
    _lastIp = lastIp;
    _smsApiResponse = smsApiResponse;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _otpExpiresAt = otpExpiresAt;
}

  User.fromJson(dynamic json) {
    _id = json['id'];
    _axId = json['ax_id']??"";
    _iagCode = json['iag_code']??"";
    _pfu = json['pfu'];
    _name = json['name'];
    _designation = json['designation'];
    _employeeId = json['employee_id'];
    _grade = json['grade'];
    _type = json['type'];
    _location = json['location'];
    _hqState = json['hq_state'];
    _territory = json['territory'];
    _team = json['team'];
    _telephoneNo = json['telephone_no'];
    _dateOfJoining = json['date_of_joining'];
    _lastWorkingDate = json['last_working_date'];
    _category = json['category'];
    _dateOfBirth = json['date_of_birth'];
    _educationQualification = json['education_qualification'];
    _gender = json['gender'];
    _maritalStatus = json['marital_status'];
    _officialEmailId = json['official_email_id'];
    _personalEmailId = json['personal_email_id'];
    _uanNumber = json['uan_number'];
    _esicStatus = json['esic_status'];
    _esicNo = json['esic_no'];
    _complianceBranch = json['compliance_branch'];
    _department = json['department'];
    _pan = json['pan'];
    _aadharNumber = json['aadhar_number'];
    _accountNumber = json['account_number'];
    _address1 = json['address_1'];
    _address2 = json['address_2'];
    _address3 = json['address_3'];
    _addressDistrict = json['address_district'];
    _addressState = json['address_state'];
    _addressPinCode = json['address_pin_code'];
    _beneficiaryName = json['beneficiary_name'];
    _ifsc = json['ifsc'];
    _bankName = json['bank_name'];
    _branchName = json['branch_name'];
    _accountBaseType = json['account_base_type'];
    _transferType = json['transfer_type'];
    _accountType = json['account_type'];
    _status = json['status'];
    _isBlockedmail = json['is_blockedmail'];
    _spineUpdateId = json['spine_update_id'];
    _spineUpdateDate = json['spine_update_date'];
    _otp = json['otp'];
    _otpSentTime = json['otp_sent_time'];
    _lastIp = json['last_ip'];
    _smsApiResponse = json['sms_api_response'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _otpExpiresAt = json['otp_expires_at'];
  }
  num? _id;
  String? _axId;
  dynamic _iagCode;
  String? _pfu;
  String? _name;
  String? _designation;
  String? _employeeId;
  String? _grade;
  String? _type;
  String? _location;
  String? _hqState;
  String? _territory;
  String? _team;
  String? _telephoneNo;
  String? _dateOfJoining;
  String? _lastWorkingDate;
  String? _category;
  String? _dateOfBirth;
  String? _educationQualification;
  String? _gender;
  String? _maritalStatus;
  String? _officialEmailId;
  String? _personalEmailId;
  String? _uanNumber;
  String? _esicStatus;
  String? _esicNo;
  String? _complianceBranch;
  String? _department;
  String? _pan;
  String? _aadharNumber;
  String? _accountNumber;
  String? _address1;
  String? _address2;
  String? _address3;
  String? _addressDistrict;
  String? _addressState;
  String? _addressPinCode;
  String? _beneficiaryName;
  String? _ifsc;
  String? _bankName;
  String? _branchName;
  String? _accountBaseType;
  String? _transferType;
  String? _accountType;
  String? _status;
  dynamic _isBlockedmail;
  dynamic _spineUpdateId;
  dynamic _spineUpdateDate;
  String? _otp;
  String? _otpSentTime;
  String? _lastIp;
  String? _smsApiResponse;
  String? _createdAt;
  String? _updatedAt;
  String? _otpExpiresAt;
User copyWith({  num? id,
  String? axId,
  dynamic iagCode,
  String? pfu,
  String? name,
  String? designation,
  String? employeeId,
  String? grade,
  String? type,
  String? location,
  String? hqState,
  String? territory,
  String? team,
  String? telephoneNo,
  String? dateOfJoining,
  String? lastWorkingDate,
  String? category,
  String? dateOfBirth,
  String? educationQualification,
  String? gender,
  String? maritalStatus,
  String? officialEmailId,
  String? personalEmailId,
  String? uanNumber,
  String? esicStatus,
  String? esicNo,
  String? complianceBranch,
  String? department,
  String? pan,
  String? aadharNumber,
  String? accountNumber,
  String? address1,
  String? address2,
  String? address3,
  String? addressDistrict,
  String? addressState,
  String? addressPinCode,
  String? beneficiaryName,
  String? ifsc,
  String? bankName,
  String? branchName,
  String? accountBaseType,
  String? transferType,
  String? accountType,
  String? status,
  dynamic isBlockedmail,
  dynamic spineUpdateId,
  dynamic spineUpdateDate,
  String? otp,
  String? otpSentTime,
  String? lastIp,
  String? smsApiResponse,
  String? createdAt,
  String? updatedAt,
  String? otpExpiresAt,
}) => User(  id: id ?? _id,
  axId: axId ?? _axId,
  iagCode: iagCode ?? _iagCode,
  pfu: pfu ?? _pfu,
  name: name ?? _name,
  designation: designation ?? _designation,
  employeeId: employeeId ?? _employeeId,
  grade: grade ?? _grade,
  type: type ?? _type,
  location: location ?? _location,
  hqState: hqState ?? _hqState,
  territory: territory ?? _territory,
  team: team ?? _team,
  telephoneNo: telephoneNo ?? _telephoneNo,
  dateOfJoining: dateOfJoining ?? _dateOfJoining,
  lastWorkingDate: lastWorkingDate ?? _lastWorkingDate,
  category: category ?? _category,
  dateOfBirth: dateOfBirth ?? _dateOfBirth,
  educationQualification: educationQualification ?? _educationQualification,
  gender: gender ?? _gender,
  maritalStatus: maritalStatus ?? _maritalStatus,
  officialEmailId: officialEmailId ?? _officialEmailId,
  personalEmailId: personalEmailId ?? _personalEmailId,
  uanNumber: uanNumber ?? _uanNumber,
  esicStatus: esicStatus ?? _esicStatus,
  esicNo: esicNo ?? _esicNo,
  complianceBranch: complianceBranch ?? _complianceBranch,
  department: department ?? _department,
  pan: pan ?? _pan,
  aadharNumber: aadharNumber ?? _aadharNumber,
  accountNumber: accountNumber ?? _accountNumber,
  address1: address1 ?? _address1,
  address2: address2 ?? _address2,
  address3: address3 ?? _address3,
  addressDistrict: addressDistrict ?? _addressDistrict,
  addressState: addressState ?? _addressState,
  addressPinCode: addressPinCode ?? _addressPinCode,
  beneficiaryName: beneficiaryName ?? _beneficiaryName,
  ifsc: ifsc ?? _ifsc,
  bankName: bankName ?? _bankName,
  branchName: branchName ?? _branchName,
  accountBaseType: accountBaseType ?? _accountBaseType,
  transferType: transferType ?? _transferType,
  accountType: accountType ?? _accountType,
  status: status ?? _status,
  isBlockedmail: isBlockedmail ?? _isBlockedmail,
  spineUpdateId: spineUpdateId ?? _spineUpdateId,
  spineUpdateDate: spineUpdateDate ?? _spineUpdateDate,
  otp: otp ?? _otp,
  otpSentTime: otpSentTime ?? _otpSentTime,
  lastIp: lastIp ?? _lastIp,
  smsApiResponse: smsApiResponse ?? _smsApiResponse,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  otpExpiresAt: otpExpiresAt ?? _otpExpiresAt,
);
  num? get id => _id;
  String? get axId => _axId;
  dynamic get iagCode => _iagCode;
  String? get pfu => _pfu;
  String? get name => _name;
  String? get designation => _designation;
  String? get employeeId => _employeeId;
  String? get grade => _grade;
  String? get type => _type;
  String? get location => _location;
  String? get hqState => _hqState;
  String? get territory => _territory;
  String? get team => _team;
  String? get telephoneNo => _telephoneNo;
  String? get dateOfJoining => _dateOfJoining;
  String? get lastWorkingDate => _lastWorkingDate;
  String? get category => _category;
  String? get dateOfBirth => _dateOfBirth;
  String? get educationQualification => _educationQualification;
  String? get gender => _gender;
  String? get maritalStatus => _maritalStatus;
  String? get officialEmailId => _officialEmailId;
  String? get personalEmailId => _personalEmailId;
  String? get uanNumber => _uanNumber;
  String? get esicStatus => _esicStatus;
  String? get esicNo => _esicNo;
  String? get complianceBranch => _complianceBranch;
  String? get department => _department;
  String? get pan => _pan;
  String? get aadharNumber => _aadharNumber;
  String? get accountNumber => _accountNumber;
  String? get address1 => _address1;
  String? get address2 => _address2;
  String? get address3 => _address3;
  String? get addressDistrict => _addressDistrict;
  String? get addressState => _addressState;
  String? get addressPinCode => _addressPinCode;
  String? get beneficiaryName => _beneficiaryName;
  String? get ifsc => _ifsc;
  String? get bankName => _bankName;
  String? get branchName => _branchName;
  String? get accountBaseType => _accountBaseType;
  String? get transferType => _transferType;
  String? get accountType => _accountType;
  String? get status => _status;
  dynamic get isBlockedmail => _isBlockedmail;
  dynamic get spineUpdateId => _spineUpdateId;
  dynamic get spineUpdateDate => _spineUpdateDate;
  String? get otp => _otp;
  String? get otpSentTime => _otpSentTime;
  String? get lastIp => _lastIp;
  String? get smsApiResponse => _smsApiResponse;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get otpExpiresAt => _otpExpiresAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['ax_id'] = _axId;
    map['iag_code'] = _iagCode;
    map['pfu'] = _pfu;
    map['name'] = _name;
    map['designation'] = _designation;
    map['employee_id'] = _employeeId;
    map['grade'] = _grade;
    map['type'] = _type;
    map['location'] = _location;
    map['hq_state'] = _hqState;
    map['territory'] = _territory;
    map['team'] = _team;
    map['telephone_no'] = _telephoneNo;
    map['date_of_joining'] = _dateOfJoining;
    map['last_working_date'] = _lastWorkingDate;
    map['category'] = _category;
    map['date_of_birth'] = _dateOfBirth;
    map['education_qualification'] = _educationQualification;
    map['gender'] = _gender;
    map['marital_status'] = _maritalStatus;
    map['official_email_id'] = _officialEmailId;
    map['personal_email_id'] = _personalEmailId;
    map['uan_number'] = _uanNumber;
    map['esic_status'] = _esicStatus;
    map['esic_no'] = _esicNo;
    map['compliance_branch'] = _complianceBranch;
    map['department'] = _department;
    map['pan'] = _pan;
    map['aadhar_number'] = _aadharNumber;
    map['account_number'] = _accountNumber;
    map['address_1'] = _address1;
    map['address_2'] = _address2;
    map['address_3'] = _address3;
    map['address_district'] = _addressDistrict;
    map['address_state'] = _addressState;
    map['address_pin_code'] = _addressPinCode;
    map['beneficiary_name'] = _beneficiaryName;
    map['ifsc'] = _ifsc;
    map['bank_name'] = _bankName;
    map['branch_name'] = _branchName;
    map['account_base_type'] = _accountBaseType;
    map['transfer_type'] = _transferType;
    map['account_type'] = _accountType;
    map['status'] = _status;
    map['is_blockedmail'] = _isBlockedmail;
    map['spine_update_id'] = _spineUpdateId;
    map['spine_update_date'] = _spineUpdateDate;
    map['otp'] = _otp;
    map['otp_sent_time'] = _otpSentTime;
    map['last_ip'] = _lastIp;
    map['sms_api_response'] = _smsApiResponse;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['otp_expires_at'] = _otpExpiresAt;
    return map;
  }

}