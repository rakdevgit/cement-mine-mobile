// To parse this JSON data, do
//
//     final materialSupervisordDashboard = materialSupervisordDashboardFromJson(jsonString);

import 'dart:convert';

MaterialSupervisordDashboard materialSupervisordDashboardFromJson(String str) =>
    MaterialSupervisordDashboard.fromJson(json.decode(str));

String materialSupervisordDashboardToJson(MaterialSupervisordDashboard data) =>
    json.encode(data.toJson());

class MaterialSupervisordDashboard {
  String? message;
  MaterialSupervisordDashboardData? data;

  MaterialSupervisordDashboard({
    this.message,
    this.data,
  });

  factory MaterialSupervisordDashboard.fromJson(Map<String, dynamic> json) =>
      MaterialSupervisordDashboard(
        message: json["message"],
        data: json["data"] == null
            ? null
            : MaterialSupervisordDashboardData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class MaterialSupervisordDashboardData {
  String? supervisor;
  num? mineralTrips;
  num? wasteTrips;
  num? truckTrips;
  String? shift;
  String? wasteTarget;
  String? target;
  String? mineralExtracted;
  String? wasteExtracted;
  String? miniralinTotalHandle;
  double? percentageComplete;
  double? percentageWasteComplete;
  double? percetageBar;
  Rom1? rom1;
  Rom2? rom2;
  Rom3? rom3;

  MaterialSupervisordDashboardData({
    this.supervisor,
    this.mineralTrips,
    this.wasteTrips,
    this.truckTrips,
    this.shift,
    this.wasteTarget,
    this.target,
    this.mineralExtracted,
    this.wasteExtracted,
    this.miniralinTotalHandle,
    this.percentageComplete,
    this.percentageWasteComplete,
    this.percetageBar,
    this.rom1,
    this.rom2,
    this.rom3,
  });

  factory MaterialSupervisordDashboardData.fromJson(
          Map<String, dynamic> json) =>
      MaterialSupervisordDashboardData(
        supervisor: json["supervisor"],
        mineralTrips: json["mineralTrips"],
        wasteTrips: json["wasteTrips"],
        truckTrips: json["truckTrips"],
        shift: json["shift"],
        wasteTarget: json["wasteTarget"],
        target: json["target"],
        mineralExtracted: json["mineralExtracted"],
        wasteExtracted: json["wasteExtracted"],
        miniralinTotalHandle: json["miniralinTotalHandle"],
        percentageComplete: json["percentageComplete"]?.toDouble(),
        percentageWasteComplete: json["percentageWasteComplete"]?.toDouble(),
        percetageBar: json["percetageBar"]?.toDouble(),
        rom1: json["ROM1"] == null ? null : Rom1.fromJson(json["ROM1"]),
        rom2: json["ROM2"] == null ? null : Rom2.fromJson(json["ROM2"]),
        rom3: json["ROM3"] == null ? null : Rom3.fromJson(json["ROM3"]),
      );

  Map<String, dynamic> toJson() => {
        "supervisor": supervisor,
        "mineralTrips": mineralTrips,
        "wasteTrips": wasteTrips,
        "truckTrips": truckTrips,
        "shift": shift,
        "wasteTarget": wasteTarget,
        "target": target,
        "mineralExtracted": mineralExtracted,
        "wasteExtracted": wasteExtracted,
        "miniralinTotalHandle": miniralinTotalHandle,
        "percentageComplete": percentageComplete,
        "percentageWasteComplete": percentageWasteComplete,
        "percetageBar": percetageBar,
        "ROM1": rom1?.toJson(),
        "ROM2": rom2?.toJson(),
        "ROM3": rom3?.toJson(),
      };
}

class Rom1 {
  String? percentage;
  num? rom1Weight;

  Rom1({
    this.percentage,
    this.rom1Weight,
  });

  factory Rom1.fromJson(Map<String, dynamic> json) => Rom1(
        percentage: json["percentage"],
        rom1Weight: json["rom1weight"],
      );

  Map<String, dynamic> toJson() => {
        "percentage": percentage,
        "rom1weight": rom1Weight,
      };
}

class Rom2 {
  num? rom2Weight;
  String? percentage;

  Rom2({
    this.rom2Weight,
    this.percentage,
  });

  factory Rom2.fromJson(Map<String, dynamic> json) => Rom2(
        rom2Weight: json["rom2weight"],
        percentage: json["percentage"],
      );

  Map<String, dynamic> toJson() => {
        "rom2weight": rom2Weight,
        "percentage": percentage,
      };
}

class Rom3 {
  num? rom3Weight;
  String? percentage;

  Rom3({
    this.rom3Weight,
    this.percentage,
  });

  factory Rom3.fromJson(Map<String, dynamic> json) => Rom3(
        rom3Weight: json["rom3weight"],
        percentage: json["percentage"],
      );

  Map<String, dynamic> toJson() => {
        "rom3weight": rom3Weight,
        "percentage": percentage,
      };
}
