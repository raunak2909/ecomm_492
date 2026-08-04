import 'dart:convert';
import 'dart:io';

import 'package:ecomm_492/data/remote/helpers/app_exception.dart';
import 'package:ecomm_492/domain/constants/app_constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiHelper {
  getAPI() {}

  Future<dynamic> postAPI({
    required String url,
    Map<String, dynamic>? mBodyParams,
    bool isAuth = false,
    Map<String, String>? mHeaders
  }) async {

    if(!isAuth){
      mHeaders ??= {};

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString(AppConstants.PREF_TOKEN_KEY) ?? "";
      mHeaders["Authorization"] = "Bearer $token";
    }



    try {
      var response = await http.post(
        Uri.parse(url),
        body: mBodyParams != null ? jsonEncode(mBodyParams) : null,
        headers: mHeaders
      );
      return returnResponse(response);
    } on SocketException catch (e) {
      throw NoInternetException(message: e.toString());
    } catch (e) {
      throw FetchDataException(message: e.toString());
    }
  }

  dynamic returnResponse(http.Response res) {
    var data = jsonDecode(res.body);
    switch (res.statusCode) {
      case 200:
        {
          return data;
        }
      case 300:
        {
          throw UnauthorisedException(message: data['message']);
        }
      case 400:
        {
          throw BadRequestException(message: data['message']);
        }

      case 500:
      case 502:
      default:
        {
          throw ServerException(message: data['message']);
        }
    }
  }
}
