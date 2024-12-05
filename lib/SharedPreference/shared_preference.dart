import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPrefrence {
  static final AppSharedPrefrence appSharedPrefrence =
      AppSharedPrefrence._internal();

  factory AppSharedPrefrence() {
    return appSharedPrefrence;
  }

  AppSharedPrefrence._internal();

  setToken(String? token) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token ?? '');
  }

  Future<String> getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') ?? '';
  }

  setUserLoginId(String userLoginId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('userLoginId', userLoginId);
  }

  Future<String> getUserLoginId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('userLoginId') ?? '';
  }

  setLoginData(String loginData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('loginData', loginData);
  }

  Future<String?> getLoginData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('loginData') ?? '';
  }

  // setLoginResponse(String? loginResponse) async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('loginResponse', loginResponse);
  // }

  // Future<String?> getLoginResponse() async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getString('loginResponse') ?? '';
  // }

  setMaterialExtractionShiftId(String? materialExtractionShiftId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'materialExtractionShiftId', materialExtractionShiftId ?? '');
  }

  Future<String> getMaterialExtractionShiftId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('materialExtractionShiftId') ?? '';
  }

  setWeighbridgeStartShiftId(String? weighbridgeShiftId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('weighbridgeShiftId', weighbridgeShiftId ?? '');
  }

  Future<String> getWeighbridgeStartShiftId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('weighbridgeShiftId') ?? '';
  }

  setStockpileStartShiftId(String? stockpileShifId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('stockpileShifId', stockpileShifId ?? '');
  }

  Future<String> getStockpileStartShiftId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('stockpileShifId') ?? '';
  }

  setSupervisorId(String? supervisorId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('supervisorId', supervisorId ?? '');
  }

  Future<String?> getSupervisorId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('supervisorId') ?? '';
  }

  setLatLong(String? latLong) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('latLong', latLong ?? '');
  }

  Future<String?> getLatLong() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('latLong') ?? '';
  }

  setRole(String? role) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('role', role ?? '');
  }

  Future<String?> getRole() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('role') ?? '';
  }

  settMaterialExtractionRole(String? materialExtractionRole) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'materialExtractionRole', materialExtractionRole ?? '');
  }

  Future<String?> getMaterialExtractionRole() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('materialExtractionRole') ?? '';
  }

  setWeighbridgeRole(String? weighbridgeRole) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('weighbridgeRole', weighbridgeRole ?? '');
  }

  Future<String?> getWeighbridgeRole() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('weighbridgeRole') ?? '';
  }

  setStockpileRole(String? stockpileRole) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('stockpileRole', stockpileRole ?? '');
  }

  Future<String?> getStockpileRole() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('stockpileRole') ?? '';
  }

  setSupervisorName(String? supervisorName) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('supervisorName', supervisorName ?? '');
  }

  Future<String?> getSupervisorName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('supervisorName') ?? '';
  }

  setStartTime(String? startTimmer) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('startTimmer', startTimmer.toString());
  }

  Future<String?> getStartTime() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('startTimmer') ?? '';
  }

  Future clear() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }
}
