import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:oremetrics/models/initial_form_model.dart';
import 'package:oremetrics/models/login_data_model.dart';

import '../models/pitbenchmodel.dart';

class ApiService {
  static const String BASE_URL = "http://192.168.29.244:8080/api/v1";
  var headers = {'Content-Type': 'application/json'};

  Future<LoginDataModel?> doLogin(
      {required String empId, required String password}) async {
    http.Response response;
    String url = '$BASE_URL/supervisor/login-supervisor';
    var body = json.encode({"supervisorId": empId, "password": password});


    try {
      response = await http.post(Uri.parse(url), headers: headers, body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      return LoginDataModel.fromJson(response.body);
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }

  Future<InitialFormModel?> getInitialFormData() async {
    http.Response response;
    String url = '$BASE_URL/pit/get-pretask-data';

    try {
      response = await http.get(Uri.parse(url), headers: headers);
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      return InitialFormModel.fromJson(response.body);
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }

  Future<PitBenchModel?> getPitBench({required String pitId}) async {
    http.Response response;
    String url = '$BASE_URL/bench/get-bench-by-pit-id/$pitId';

    try {
      response = await http.get(Uri.parse(url), headers: headers);
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      return PitBenchModel.fromJson(response.body);
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }
}
