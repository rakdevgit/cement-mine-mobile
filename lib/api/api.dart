import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:oremetrics/models/get_all_dumpers_List_model.dart';
import 'package:oremetrics/models/get_user_profile_model.dart';
import 'package:oremetrics/models/initial_form_model.dart';
import 'package:oremetrics/models/login_data_model.dart';
import 'package:oremetrics/models/startLoadingModel.dart';

import '../SharedPreference/shared_preference.dart';
import '../const/appPrint.dart';
import '../models/MaterialSupervisordDashboardModel.dart';
import '../models/add_weigh_bridge_data_model.dart';
import '../models/completed_feeding_trip_model.dart';
import '../models/get_all_track_list_data_model.dart';
import '../models/get_shift_data_Model.dart';
import '../models/get_tripData_by_dumper_id_model.dart';
import '../models/get_trip_by_date_model.dart';
import '../models/get_trip_by_supervisor_Model.dart';
import '../models/pre_feeding_data_model.dart';
import '../models/shift_predata_model.dart';
import '../models/start_feeding_trip_model.dart';
import '../models/start_shift_model.dart';
import '../models/stockpile_dashboard_model.dart';
import '../models/stockpile_end_shift_model.dart';
import '../models/stockpile_shift_pre_data_Model.dart';
import '../models/stockpile_start_shift_model.dart';
import '../models/stockpile_trip_model.dart';
import '../models/weighbridge_dashboard_model.dart';
import '../models/weighbridge_end_shift_model.dart';
import '../models/weighbridge_shift_pre_data_model.dart';
import '../models/weighbridge_start_shift_model.dart';

Future<String> getToken() async {
  return await AppSharedPrefrence().getToken();
}

class ApiService {
  static const String BASE_URL = "https://digitalmines.in/api/v1";

  var headers = {
    'Content-Type': 'application/json',
  };

  Future<LoginDataModel?> doLogin(
      {required String empId, required String password}) async {
    http.Response response;
    String url = '$BASE_URL/supervisor/login-supervisor';
    print('$BASE_URL');
    var body = json.encode({"supervisorId": empId, "password": password});

    try {
      response = await http.post(Uri.parse(url), headers: headers, body: body);
      // print('Status Code: ${response.statusCode}');
      print('Response Body11111111111: ${response.body}');
      // LoginDataModel.fromJson(response.body);
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return LoginDataModel.fromJson(json.decode(response.body));
      // return LoginDataModel.fromJson(response.body);
    } else if (response.statusCode == 403) {
      return LoginDataModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return null;
    }
  }

  Future<InitialFormModel?> getInitialFormData() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/pit/get-pretask-data';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body2222222222: ${response.body}');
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

  Future<String?> startLoading({
    required String pitId,
    required String benchId,
    required String loadingId,
    required String loadingOperatorId,
    required String material,
    required String dumperId,
    required String dumperOperatorId,
    required String startTime,
    required String section,
    required String moistureContent,
    required String subGrade,
    required String shift,
    String? token,
  }) async {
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
      "startTime": startTime,
      "section": section,
      "moistureContent": moistureContent,
      "subGrade": subGrade,
      "shift": shift,
    });

    try {
      response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: body,
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body3333333333333: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = startLoadingModelFromJson(response.body);
      return data.data?.id;
    } else {
      // Handle other status codes
      print('Failed to start loading: ${response.statusCode}');
      return null;
    }
  }

  Future<String?> endLoading(
      {required tripId, required String endTime, String? token}) async {
    http.Response response;
    String url = '$BASE_URL/trip/end-loading/$tripId';
    var body = json.encode({"endTime": endTime});
    print('body=== $body');

    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body444444444444: ${response.body}');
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
      {required tripId,
      required String destinationId,
      String? token,
      required String feedBack}) async {
    http.Response response;
    String url = '$BASE_URL/trip/create-trip/$tripId';
    var body =
        json.encode({"destinationId": destinationId, "feedback": feedBack});
    print("body =========== $body");
    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body5555555555: ${response.body}');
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

  Future<GetAllDumpersListModel?> getAllDumpersListData() async {
    http.Response response;
    String url = '$BASE_URL/weighbridge/getAllDumpersList';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          // 'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body666666666666: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response);
      return GetAllDumpersListModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetAllDumpersListModel.fromJson(json.decode(response.body));
    }
  }

  Future<GetTripDataByDumperId?> getTripByDumperId({
    required String dumperId,
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/weighbridge/getTripDataByDumperId';
    var jsonObject = {"id": dumperId};
    appPrint('JSON object before encoding: $jsonObject');

    var body = json.encode(jsonObject);
    appPrint('Encoded JSON body: $body');

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body77777777777: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      appPrint('response.body ======================== $response.body');
      return GetTripDataByDumperId.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetTripDataByDumperId.fromJson(json.decode(response.body));
    }
  }

  Future<AddWeighbridgeData?> getAddWeighbridgeData({
    required String dumperId,
    required String dumperOperatorId,
    required String weight,
    required String mineId,
    required String loadingId,
    required String loadingOperatorId,
    required String material,
    required String destinationId,
    required String tripId,
    String? token,
    required String feedBack,
  }) async {
    http.Response response;
    String url = '$BASE_URL/weighbridge/addWeighbridgeData';
    var body = json.encode({
      "tripId": tripId,
      "dumper": dumperId,
      "dumperOperator": dumperOperatorId,
      "weight": weight,
      "mine": mineId,
      "loading": loadingId,
      "loadingOperator": loadingOperatorId,
      "material": material,
      "destination": destinationId,
      "feedback": feedBack,
    });

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body8888888888888: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AddWeighbridgeData.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return AddWeighbridgeData.fromJson(json.decode(response.body));
    }
  }

  Future<GetUserProfile?> getUserProfile({
    required String userId,
    // String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/getUserProfile';
    var body = json.encode({
      "id": userId,
    });

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body99999999999999: ${response}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetUserProfile.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetUserProfile.fromJson(json.decode(response.body));
    }
  }

  Future<GetAllTrackData?> getAllTrackListData({
    String? token,
  }) async {
    http.Response response;
    String url = '$BASE_URL/tripTwo/get-tripTwo-by-date';

    print('Request URL: $url');
    print('Token: $token');

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body 10000000000000: ${response.body}');
    } on Exception catch (e) {
      print("Exception: $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('Successful response: ${response.body}');
      return GetAllTrackData.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetAllTrackData.fromJson(json.decode(response.body));
    }
  }

  Future<GetPreFeedingModel?> getPreFeedingData({
    String? token,
  }) async {
    http.Response response;
    String url = '$BASE_URL/tripTwo/get-preFeeding-data';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body1111111111111: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return GetPreFeedingModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetPreFeedingModel.fromJson(json.decode(response.body));
    }
  }

  Future<GetStartFeedingTrip?> getStartFeedingTripData({
    required String plantId,
    required String stockpile,
    required String loading,
    required String loadingOperator,
    required String minerals,
    required String dumper,
    required String dumperOperator,
    required String startTime,
    required String weight,
    String? token,
  }) async {
    http.Response response;
    String url = '$BASE_URL/tripTwo/start-loading-tripTwo';
    var body = json.encode({
      "plantId": plantId,
      "stockpile": stockpile,
      "loading": loading,
      "loadingOperator": loadingOperator,
      "minerals": minerals,
      "dumper": dumper,
      "dumperOperator": dumperOperator,
      "tripStatus": "InProgress",
      "startTime": startTime,
      "weight": weight,
    });

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body122222222222222: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetStartFeedingTrip.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetStartFeedingTrip.fromJson(json.decode(response.body));
    }
  }

  Future<String?> stopFeedingTrip({
    required stopTripId,
    required endtime,
    required token,
  }) async {
    http.Response response;
    String url = '$BASE_URL/tripTwo/end-tripTwo-loading/$stopTripId';
    var body = json.encode({
      "endtime": endtime,
    });
    print("body =========== $body");
    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body1333333333: ${response.body}');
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

  Future<GetCompletedFeedingTripByDate?> getCompletedFeedingTrip({
    String? token,
  }) async {
    http.Response response;
    String url = '$BASE_URL/tripTwo/get-completed-tripTwo-by-date';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body14444444: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return GetCompletedFeedingTripByDate.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetCompletedFeedingTripByDate.fromJson(json.decode(response.body));
    }
  }

  Future<GetTripsByDateModel?> getTripByDate() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/trip/get-trips-by-date';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body155555555555555: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('{}}{}{}{}{}{}{}{}{}{}{}{{}{}}{}{{}{$response');
      return GetTripsByDateModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetTripsByDateModel.fromJson(json.decode(response.body));
    }
  }

  Future<GetTripsByDateModel?> getWeighbridgeTripByDate() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/weighbridgeshift/get-trips-by-date-weighbridge';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body155555555555555: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('{}}{}{}{}{}{}{}{}{}{}{}{{}{}}{}{{}{$response');
      return GetTripsByDateModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetTripsByDateModel.fromJson(json.decode(response.body));
    }
  }

  // Future<GetTripBySupervisorModel?> getTripBySupervisor({
  //   String? token,
  // }) async {
  //   String myToken = await getToken();
  //   http.Response response;
  //   String url = '$BASE_URL/weighbridge/getTripBySupervisor';
  //   print('Token<><><><><><><><><><><><><><>< $token');

  //   try {
  //     response = await http.get(
  //       Uri.parse(url),
  //       headers: {
  //         'Authorization': 'Bearer $myToken',
  //         'Content-Type': 'application/json',
  //       },
  //     );
  //     print('Status Code: ${response.statusCode}');
  //     print('Response Body16666666666: ${response.body}');
  //   } on Exception catch (e) {
  //     print("Exception $e");
  //     return null;
  //   }

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     print('response()()()()()()() $response');
  //     return GetTripBySupervisorModel.fromJson(json.decode(response.body));
  //   } else {
  //     print("Error Status Code: ${response.statusCode}");
  //     print("Error Body: ${response.body}");
  //     return GetTripBySupervisorModel.fromJson(json.decode(response.body));
  //   }
  // }

  Future<StartShiftModel?> getstartShift({
    required String shiftStartTime,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/shift/start-shift';
    var body = json.encode({
      "shiftStartTime": shiftStartTime,
    });

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body122222222222222: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return StartShiftModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return StartShiftModel.fromJson(json.decode(response.body));
    }
  }

  Future<ShiftPredataModel?> getShiftPredata({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/shift/get-shift-predata';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body1888888: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return ShiftPredataModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return ShiftPredataModel.fromJson(json.decode(response.body));
    }
  }

  Future<String?> updateShift({
    required String supervisorShiftId,
    required String shiftName,
    required String pitId,
    required String section,
    required String loadingUnit,
    required String hourMeterStart,
    required String loadingLat,
    required String loadingLong,
    required String machineStartTime,
    String? whyRestart,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/shift/update-shift';
    var body = json.encode({
      "supervisorShiftId": supervisorShiftId,
      "shiftName": shiftName,
      "pit": pitId,
      "section": section,
      "loadingUnit": loadingUnit,
      "hourMeterStart": hourMeterStart,
      "loadingLat": loadingLat,
      "loadingLong": loadingLong,
      "MachineStartTime": machineStartTime,
      "whyRestart": whyRestart
    });
    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body1999999: ${response.body}');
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

  // ========================================================================================================================================================================

  Future<GetAllDumpersListModel?> getAllStockpileData() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/stockpile/get-stockpile-dumpers-trips';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body2000000000: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response);
      return GetAllDumpersListModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetAllDumpersListModel.fromJson(json.decode(response.body));
    }
  }

  Future<GetTripDataByDumperId?> getStockpileTripByDumperId({
    required String dumperId,
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/stockpile/getTripDataByDumperId';
    var body = json.encode({"id": dumperId});

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body211111111111: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      appPrint(response.body);
      return GetTripDataByDumperId.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetTripDataByDumperId.fromJson(json.decode(response.body));
    }
  }

  Future<String?> stockpileCompleteTrip({
    required tripId,
  }) async {
    String myToken = await getToken();
    print('000000000000000000000000000000000 $myToken');
    http.Response response;
    String url = '$BASE_URL/stockpile/complete-trip-one';
    var body = json.encode({
      "tripId": tripId,
    });

    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body2222222: ${response.body}');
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

  Future<String?> endShift({
    required String supervisorShiftId,
    required String hourMeterEnd,
    required String MachineEndTime,
    required String shiftEndTime,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/shift/end-shift';
    var body = json.encode({
      "supervisorShiftId": supervisorShiftId,
      "hourMeterEnd": hourMeterEnd,
      "MachineEndTime": MachineEndTime,
      "shiftEndTime": shiftEndTime,
    });
    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body2333333: ${response.body}');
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

  Future<MaterialSupervisordDashboard?>
      getAllMaterialSupervisordDashboard() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/get-material-supervisor-dashboard';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body244444444444: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response);
      return MaterialSupervisordDashboard.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return MaterialSupervisordDashboard.fromJson(json.decode(response.body));
    }
  }

  Future<String?> getdownloadMaterialSupervisorReport() async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/downloadMaterialSupervisorReport';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body2555555555: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response);
      return response.body;
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return response.body;
    }
  }

  Future<GetShiftDataModel?> getEndShifData({
    required String shiftId,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/shift/get-shift-data';
    var body = json.encode({});

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body26666666666666: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      appPrint('response.body___________________ $response.body');
      return GetShiftDataModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetShiftDataModel.fromJson(json.decode(response.body));
    }
  }

  Future<GetWeighbridgeStartShiftModel?> getWeighbridgeStartShift({
    String? token,
    required String shiftName,
    required String startTime,
    required String weighbridge,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/weighbridgeshift/start-weighbridgeshift';
    var body = json.encode({
      "shiftName": shiftName,
      "startTime": startTime,
      "Weighbridge": weighbridge
    });

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body27777777777: ${response}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetWeighbridgeStartShiftModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetWeighbridgeStartShiftModel.fromJson(json.decode(response.body));
    }
  }

  Future<GetWeighbridgeShiftPreDataModel?> getWeighbridgeShiftPredata({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/weighbridgeshift/get-weighbridgeshift-predata';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body2888888888: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return GetWeighbridgeShiftPreDataModel.fromJson(
          json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetWeighbridgeShiftPreDataModel.fromJson(
          json.decode(response.body));
    }
  }

  // Future<String?> weighbridgeupdateShift({
  //   required String supervisorShiftId,
  //   required String shiftName,
  //   required String startTime,
  //   required String weighbridge,
  // }) async {
  //   String myToken = await getToken();
  //   http.Response response;
  //   String url = '$BASE_URL/weighbridgeshift/update-weighbridgeshift';
  //   var body = json.encode({
  //     "supervisorShiftId": supervisorShiftId,
  //     "shiftName": shiftName,
  //     "startTime": startTime,
  //     "Weighbridge": weighbridge
  //   });
  //   try {
  //     response = await http.patch(Uri.parse(url),
  //         headers: {
  //           'Authorization': 'Bearer $myToken',
  //           'Content-Type': 'application/json',
  //         },
  //         body: body);
  //     print('Status Code: ${response.statusCode}');
  //     print('Response Body2999999: ${response.body}');
  //   } on Exception catch (e) {
  //     print("Exception $e");
  //     return null;
  //   }

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return response.body;
  //   } else {
  //     print("Error Status Code: ${response.statusCode}");
  //     print("Error Body: ${response.body}");
  //     return null;
  //   }
  // }

  Future<GetStockpileShiftDataModel?> getStockpileStartShift({
    String? token,
    required String shiftName,
    required String startTime,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/stockpileshift/start-stockpileshift';
    var body = json.encode({
      "shiftName": shiftName,
      "startTime": startTime,
    });

    try {
      response = await http.post(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body300000000: ${response}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      return GetStockpileShiftDataModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetStockpileShiftDataModel.fromJson(json.decode(response.body));
    }
  }

  Future<GetStockpileShiftPreDataModel?> getStockpileShiftPredata({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/stockpileshift/get-stockpileshift-predata';

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body3111111111: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return GetStockpileShiftPreDataModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return GetStockpileShiftPreDataModel.fromJson(json.decode(response.body));
    }
  }

  // Future<String?> stockpileUpdateShift({
  //   required String supervisorShiftId,
  //   required String shiftName,
  //   required String startTime,
  //   required String stockpile,
  // }) async {
  //   String myToken = await getToken();
  //   http.Response response;
  //   String url = '$BASE_URL/stockpileshift/update-stockpileshift';
  //   var body = json.encode({
  //     "supervisorShiftId": supervisorShiftId,
  //     "shiftName": shiftName,
  //     "startTime": startTime,
  //     "stockpile": stockpile
  //   });
  //   try {
  //     response = await http.patch(Uri.parse(url),
  //         headers: {
  //           'Authorization': 'Bearer $myToken',
  //           'Content-Type': 'application/json',
  //         },
  //         body: body);
  //     print('Status Code: ${response.statusCode}');
  //     print('Response Body32222222222: ${response.body}');
  //   } on Exception catch (e) {
  //     print("Exception $e");
  //     return null;
  //   }

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return response.body;
  //   } else {
  //     print("Error Status Code: ${response.statusCode}");
  //     print("Error Body: ${response.body}");
  //     return null;
  //   }
  // }

  Future<StockpileTripModel?> getStockpileTrips({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/stockpile/get-WeightDone-tripdata-byDay';
    print('Token<><><><><><><><><><><><><><>< $token');

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body33333333333: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return StockpileTripModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return StockpileTripModel.fromJson(json.decode(response.body));
    }
  }

  Future<String?> endWeighbridgeShift({
    required String supervisorShiftId,
    required String endTime,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/weighbridgeshift/end-weighbridgeshift';
    var body = json.encode({
      "supervisorShiftId": supervisorShiftId,
      "endTime": endTime,
    });
    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body344444444: ${response.body}');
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

  Future<WeighbridgeEndShiftModel?> getWeighbridgeEndShiftData({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/weighbridgeshift/get-weighbridgeshift-data';
    print('Token<><><><><><><><><><><><><><>< $token');

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body35555555555: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return WeighbridgeEndShiftModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return WeighbridgeEndShiftModel.fromJson(json.decode(response.body));
    }
  }

  Future<StockpileEndShiftModel?> getStockpileEndShiftData({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/stockpileshift/get-Stockpileshift-data';
    print('Token<><><><><><><><><><><><><><>< $token');

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body36666666666: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return StockpileEndShiftModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return StockpileEndShiftModel.fromJson(json.decode(response.body));
    }
  }

  Future<String?> endStockpileShift({
    required String supervisorShiftId,
    required String endTime,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/stockpileshift/end-stockpileshift';
    var body = json.encode({
      "supervisorShiftId": supervisorShiftId,
      "endTime": endTime,
    });
    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body377777777: ${response.body}');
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

  Future<StockpileDashboardModel?> getStockpileDashboardData({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/get-stockpile-supervisor-dashboard';
    print('Token<><><><><><><><><><><><><><>< $token');

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body388888888: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return StockpileDashboardModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return StockpileDashboardModel.fromJson(json.decode(response.body));
    }
  }

  Future<WeighbridgeDashboardModel?> getWeighbridgeDashboardData({
    String? token,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/get-weighbridge-supervisor-dashboard';
    print('Token<><><><><><><><><><><><><><>< $token');

    try {
      response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $myToken',
          'Content-Type': 'application/json',
        },
      );
      print('Status Code: ${response.statusCode}');
      print('Response Body399999999999: ${response.body}');
    } on Exception catch (e) {
      print("Exception $e");
      return null;
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('response()()()()()()() $response');
      return WeighbridgeDashboardModel.fromJson(json.decode(response.body));
    } else {
      print("Error Status Code: ${response.statusCode}");
      print("Error Body: ${response.body}");
      return WeighbridgeDashboardModel.fromJson(json.decode(response.body));
    }
  }

  Future<String?> logOutShift({
    required String supervisorId,
  }) async {
    String myToken = await getToken();
    http.Response response;
    String url = '$BASE_URL/supervisor/logout-supervisor';
    var body = json.encode({
      "supervisorId": supervisorId,
    });
    try {
      response = await http.patch(Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $myToken',
            'Content-Type': 'application/json',
          },
          body: body);
      print('Status Code: ${response.statusCode}');
      print('Response Body377777777: ${response.body}');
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
