import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:physio/constants/urls.dart';
import 'package:physio/services/local.dart';

class ApiHelper {
  late Dio client;
  ApiHelper() {
    client = Dio();
    client.options.baseUrl = AppUrls.baseurl;
  }

  Future<HTTPResponse<T>> postmetheod<T>({
    required String url,
    required var parameters,
  }) async {
    var header = {
      "Authorization": LocalService.token ?? "",
      "userid": LocalService.id ?? ""
    };
    if (kDebugMode) {
      print('CALLING API  : ${AppUrls.baseurl + url}');
      print("METHEOD      : POST");
      print("HEADER       : $header");
      print("PARAMETERS   : $parameters");
    }
    client.options.headers = header;

    try {
      var response = await client.post(url, data: parameters);
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 400 ||
          response.statusCode == 401) {
        if (kDebugMode) {
          print("............................................................");
          print('RESPONSE FOR API  : ${AppUrls.baseurl + url}');
          print(response.data);
        }
        return HTTPResponse(
            isSuccessfull: true, message: 'success', data: response.data);
      } else {
        if (kDebugMode) {
          print('API HITTING FAILED.....DATA NOT FOUND');
        }
        return HTTPResponse(
            isSuccessfull: false,
            message: kDebugMode
                ? response.data
                : 'invalid response please try again later',
            status: response.statusCode);
      }
    } on HttpException {
      if (kDebugMode) {
        print('API HITTING FAILED.....HTTP EXCEPTION');
      }
      return HTTPResponse(isSuccessfull: false, message: 'Couldn\'t find data');
    } on SocketException {
      if (kDebugMode) {
        print('API HITTING FAILED.....SOCKET EXCEPTION');
      }
      return HTTPResponse(
          isSuccessfull: false,
          message: 'unable to reach internet please try again later ');
    } on FormatException {
      if (kDebugMode) {
        print('API HITTING FAILED.....FORMAT EXCEPTION');
      }
      return HTTPResponse(
          isSuccessfull: false,
          message:
              'invalid response recieved from server please try again later ');
    } catch (e) {
      return HTTPResponse(
          isSuccessfull: false,
          message: 'Something went wrong please try again later');
    }
  }

  Future<HTTPResponse<T>> getmetheod<T>({required String url}) async {
    var header = {
      "Authorization": LocalService.token ?? "",
      "userid": LocalService.id
    };
    client.options.headers = header;
    if (kDebugMode) {
      print("............................................................");
      print('CALLING API  : ${AppUrls.baseurl + url}');
      print("METHEOD      : GET");
      print("HEADER       : $header");
    }
    try {
      var response = await client.get(url);
      if (kDebugMode) {
        print("............................................................");
        print('RESPONSE FOR API  : ${AppUrls.baseurl + url}');
        print(response.data);
      }
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 400 ||
          response.statusCode == 401 ||
          response.statusCode == 404) {
        return HTTPResponse(
            isSuccessfull: true, message: 'success', data: response.data);
      } else {
        return HTTPResponse(
            isSuccessfull: false,
            message: kDebugMode
                ? response.data
                : 'invalid response please try again later',
            status: response.statusCode);
      }
    } on HttpException {
      return HTTPResponse(isSuccessfull: false, message: 'Couldn\'t find data');
    } on SocketException {
      return HTTPResponse(
          isSuccessfull: false,
          message: 'unable to reach internet please try again later ');
    } on FormatException {
      return HTTPResponse(
          isSuccessfull: false,
          message:
              'invalid response recieved from server please try again later ');
    } catch (e) {
      return HTTPResponse(
          isSuccessfull: false,
          message: 'Something went wrong please try again later');
    }
  }

  Future<HTTPResponse<T>> putmetheod<T>(
      {required String url, required var parameters}) async {
    var header = {
      "Authorization": LocalService.token ?? "",
      "userid": LocalService.id
    };
    client.options.headers = header;

    try {
      var response = await client.put(url, data: parameters);
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 400 ||
          response.statusCode == 401) {
        if (kDebugMode) {
          print("............................................................");
          print('CALLING API  : ${AppUrls.baseurl + url}');
          print("HEADER       : $header");
          print("PARAMETERS   : $parameters");
          print(response.data);
        }
        return HTTPResponse(
            isSuccessfull: true, message: 'success', data: response.data);
      } else {
        if (kDebugMode) {
          print('API HITTING FAILED.....DATA NOT FOUND');
        }
        return HTTPResponse(
            isSuccessfull: false,
            message: kDebugMode
                ? response.data
                : 'invalid response please try again later',
            status: response.statusCode);
      }
    } on HttpException {
      if (kDebugMode) {
        print('API HITTING FAILED.....HTTP EXCEPTION');
      }
      return HTTPResponse(isSuccessfull: false, message: 'Couldn\'t find data');
    } on SocketException {
      if (kDebugMode) {
        print('API HITTING FAILED.....SOCKET EXCEPTION');
      }
      return HTTPResponse(
          isSuccessfull: false,
          message: 'unable to reach internet please try again later ');
    } on FormatException {
      if (kDebugMode) {
        print('API HITTING FAILED.....FORMAT EXCEPTION');
      }
      return HTTPResponse(
          isSuccessfull: false,
          message:
              'invalid response recieved from server please try again later ');
    } catch (e) {
      return HTTPResponse(
          isSuccessfull: false,
          message: 'Something went wrong please try again later');
    }
  }
}

class HTTPResponse<T> {
  bool isSuccessfull;
  T? data;
  String message;
  int? status;
  HTTPResponse(
      {required this.isSuccessfull,
      this.data,
      required this.message,
      this.status});
}
