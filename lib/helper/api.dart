import 'package:dio/dio.dart';

class Api {
  final Dio dio = Dio();
  Future<Response> getResponse({required String url,String? token}) async {

       Map<String, dynamic> headers = {};

    if (token != null) {
      headers.addAll({"Authorization": "Bearer $token"});
    }

    Response response = await dio.get(url,options: Options(headers: headers));
    if (response.statusCode == 200) {
      print("response ${response.statusCode}");
      return response;
    } else {
      throw Exception(
        "there is a problem in states code ${response.statusCode}",
      );
    }
  }
  

  Future<dynamic> post({
    required String url,
   required dynamic data,
    String? token,
  }) async {
    Map<String, dynamic> headers = {};

    if (token != null) {
      headers.addAll({"Authorization": "Bearer $token"});
    }

    Response response = await dio.post(
      url,
      data: data,
      options: Options(
        headers: headers,
        // headers
      ),
    );
    if(response.statusCode==200){
    Map<String,dynamic>dataMap=response.data;
    
    print(response.data);
    return dataMap;
    }
    else{
      throw Exception("error with statesCose ${response.statusCode} , body ${response.data}");
    }
  }


   Future<dynamic> put({
    required String url,
   required dynamic data,
    String? token,
  }) async {
    Map<String, dynamic> headers = {};

    headers.addAll({
      "Content-Type":"application/x-www-form-urlencoded"
    });

    if (token != null) {
      headers.addAll({"Authorization": "Bearer $token"});
    }

    Response response = await dio.put(
      url,
      data: data,
      options: Options(
        headers: headers,
        // headers
      ),
    );
    if(response.statusCode==200){
    Map<String,dynamic>dataMap=response.data;
    
    print(response.data);
    return dataMap;}
    else{
      throw Exception("error with statesCose ${response.statusCode} , body ${response.data}");
    }
  }
}
