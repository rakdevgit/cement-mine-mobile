import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:oremetrics/models/initial_form_model.dart';
import 'package:oremetrics/models/login_data_model.dart';
import 'package:oremetrics/models/startLoadingModel.dart';

class ApiService {
  static const String BASE_URL = "http://192.168.29.243:8080/api/v1";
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
      return InitialFormModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }

  Future<String?> startLoading(
      {required String pitId,
      required String benchId,
      required String loadingId,
      required String loadingOperatorId,
      required String material,
      required String dumperId,
      required String dumperOperatorId,
      required String startTime}) async {
    http.Response response;
    String url = '$BASE_URL/trip/start-loading';
    var body = json.encode({
      "pitId": pitId,
      "benchId": benchId,
      "loadingId": loadingId,
      "loadingOperatorId": loadingOperatorId,
      "material": material,
      "dumperId": dumperId,
      "dumperOperatorId": dumperOperatorId,
      "tripStatus": "InProgress",
      "startTime": startTime
    });
    try {
      response = await http.post(Uri.parse(url), headers: headers, body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = startLoadingModelFromJson(response.body);
      return data.data?.id;
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }

  Future<String?> endLoading({required tripId, required String endTime}) async {
    http.Response response;
    String url = '$BASE_URL/trip/end-loading/$tripId';
    var body = json.encode({"endTime": endTime});
    try {
      response = await http.patch(Uri.parse(url), headers: headers, body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.body;
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }

  Future<String?> createTrip(
      {required tripId, required String destinationId}) async {
    http.Response response;
    String url = '$BASE_URL/trip/create-trip/$tripId';
    var body = json.encode({"destinationId": destinationId});
    try {
      response = await http.patch(Uri.parse(url), headers: headers, body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.body;
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }
}
