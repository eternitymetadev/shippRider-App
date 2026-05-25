import 'dart:io';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:shiprider/Authentication/Model/VerifyOTP_Response.dart';
import 'package:shiprider/PRS/Model/Driver_Task_Response.dart';
import 'package:shiprider/Scanner/Model/Verify_LR_Response.dart';
import 'package:shiprider/Verify_LR/Model/Consignor_Name_Response.dart';
import 'package:shiprider/Verify_LR/Model/Regional_Client_Response.dart';
import '../../Util/Export.dart';
import '../MyAccount/Model/Profile_Response.dart';
import '../PRS/Model/Accept_Boxes_Response.dart';



part 'Apiservices.g.dart';

@RestApi(baseUrl: Utility.base_url)
abstract class ApiServices {
  factory ApiServices(Dio dio, {baseUrl}) {
    dio.options = BaseOptions(
        validateStatus: (status) {
          // 200-299 ke alawa 404 ko bhi accept karo
          return status != null && (status >= 200 && status < 300 || status == 404);
        },
        receiveTimeout: Duration(seconds: 200),
        connectTimeout: Duration(seconds: 200));
    return _ApiServices(dio, baseUrl: baseUrl);
  }

  //Login
  @POST("api/send-otp")
  Future<LoginResponse> Login_Service(@Field("phone") String phone);

  //Verify OTP
  @POST("api/verify-otp")
  Future<VerifyOtpResponse> VerifyOTP_Service(
      @Field("phone") String phone, @Field("otp") String otp);

  //Regional Client
  @GET("api/clientList")
  Future<RegionalClientResponse?> Regional_Client(
      @Header("Authorization") String authorization);

  //Consignor Name
  @POST("api/getConsigner")
  Future<ConsignorNameResponse?> Consigner_Name(
      @Header("Authorization") String authorization,
      @Field("regclient_id") String regclient_id);

  //Verify LR
  @POST("api/verify-lr")
  Future<VerifyLrResponse?> Verify_LR(
      @Header("Authorization") String authorization,
     @Field("lr_no") String lr_no,
      @Field("driverID") String driverID,);

  //Verify LR
  @POST("api/verify-lr")
  Future<VerifyLrResponse?> Verify_Invoice(
      @Header("Authorization") String authorization,
      @Field("client") String client,
      @Field("consigner") String consigner,
      @Field("invoice_no") String invoice_no,);

  //Profile
  @GET("api/profile")
  Future<ProfileResponse?> Profile_details(
      @Header("Authorization") String authorization);

  //Driver Task
  @GET("api/getdriver-task-request/{phone}")
  Future<DriverTaskResponse?> Driver_Task(
      @Header("Authorization") String authorization,
      @Path("phone") String phone);

  //Accept Request
  @POST("api/pickup-requests/accept")
  Future<AcceptBoxesResponse?> Accept_Request(
      @Header("Authorization") String authorization,
      @Field("task_id") String task_id,
      @Field("actual_invoice") String actual_invoice,
      @Field("actual_box") String actual_box);





}
