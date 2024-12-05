// // // To parse this JSON data, do
// // //
// // //     final initialFormModel = initialFormModelFromJson(jsonString);

// // import 'dart:convert';

// // InitialFormModel initialFormModelFromJson(String str) =>
// //     InitialFormModel.fromJson(json.decode(str));

// // String initialFormModelToJson(InitialFormModel data) =>
// //     json.encode(data.toJson());

// // class InitialFormModel {
// //   String? message;
// //   InitialFormData? data;

// //   InitialFormModel({
// //     this.message,
// //     this.data,
// //   });

// //   factory InitialFormModel.fromJson(Map<String, dynamic> json) =>
// //       InitialFormModel(
// //         message: json["message"],
// //         data: json["data"] == null
// //             ? null
// //             : InitialFormData.fromJson(json["data"]),
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "message": message,
// //         "data": data?.toJson(),
// //       };
// // }

// // class InitialFormData {
// //   List<Pit>? pits;
// //   List<String>? section;
// //   List<Bench>? bench;
// //   List<Loading>? loading;
// //   List<Operator>? loadingOperator;
// //   List<String>? material;
// //   List<String>? subGrade;
// //   List<String>? moistureContent;
// //   List<Dumper>? dumper;
// //   List<Operator>? dumperOperator;
// //   List<Destination>? destinationStockpile;
// //   List<Destination>? destinationWaste;

// //   InitialFormData({
// //     this.pits,
// //     this.section,
// //     this.bench,
// //     this.loading,
// //     this.loadingOperator,
// //     this.material,
// //     this.subGrade,
// //     this.moistureContent,
// //     this.dumper,
// //     this.dumperOperator,
// //     this.destinationStockpile,
// //     this.destinationWaste,
// //   });

// //   factory InitialFormData.fromJson(Map<String, dynamic> json) =>
// //       InitialFormData(
// //         pits: json["pits"] == null
// //             ? []
// //             : List<Pit>.from(json["pits"]!.map((x) => Pit.fromJson(x))),
// //         section: json["section"] == null
// //             ? []
// //             : List<String>.from(json["section"]!.map((x) => x)),
// //         bench: json["bench"] == null
// //             ? []
// //             : List<Bench>.from(json["bench"]!.map((x) => Bench.fromJson(x))),
// //         loading: json["loading"] == null
// //             ? []
// //             : List<Loading>.from(
// //                 json["loading"]!.map((x) => Loading.fromJson(x))),
// //         loadingOperator: json["loadingOperator"] == null
// //             ? []
// //             : List<Operator>.from(
// //                 json["loadingOperator"]!.map((x) => Operator.fromJson(x))),
// //         material: json["material"] == null
// //             ? []
// //             : List<String>.from(json["material"]!.map((x) => x)),
// //         subGrade: json["subGrade"] == null
// //             ? []
// //             : List<String>.from(json["subGrade"]!.map((x) => x)),
// //         moistureContent: json["moistureContent"] == null
// //             ? []
// //             : List<String>.from(json["moistureContent"]!.map((x) => x)),
// //         dumper: json["dumper"] == null
// //             ? []
// //             : List<Dumper>.from(json["dumper"]!.map((x) => Dumper.fromJson(x))),
// //         dumperOperator: json["dumperOperator"] == null
// //             ? []
// //             : List<Operator>.from(
// //                 json["dumperOperator"]!.map((x) => Operator.fromJson(x))),
// //         destinationStockpile: json["destinationStockpile"] == null
// //             ? []
// //             : List<Destination>.from(json["destinationStockpile"]!
// //                 .map((x) => Destination.fromJson(x))),
// //         destinationWaste: json["destinationWaste"] == null
// //             ? []
// //             : List<Destination>.from(
// //                 json["destinationWaste"]!.map((x) => Destination.fromJson(x))),
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "pits": pits == null
// //             ? []
// //             : List<dynamic>.from(pits!.map((x) => x.toJson())),
// //         "section":
// //             section == null ? [] : List<dynamic>.from(section!.map((x) => x)),
// //         "bench": bench == null
// //             ? []
// //             : List<dynamic>.from(bench!.map((x) => x.toJson())),
// //         "loading": loading == null
// //             ? []
// //             : List<dynamic>.from(loading!.map((x) => x.toJson())),
// //         "loadingOperator": loadingOperator == null
// //             ? []
// //             : List<dynamic>.from(loadingOperator!.map((x) => x.toJson())),
// //         "material":
// //             material == null ? [] : List<dynamic>.from(material!.map((x) => x)),
// //         "subGrade":
// //             subGrade == null ? [] : List<dynamic>.from(subGrade!.map((x) => x)),
// //         "moistureContent": moistureContent == null
// //             ? []
// //             : List<dynamic>.from(moistureContent!.map((x) => x)),
// //         "dumper": dumper == null
// //             ? []
// //             : List<dynamic>.from(dumper!.map((x) => x.toJson())),
// //         "dumperOperator": dumperOperator == null
// //             ? []
// //             : List<dynamic>.from(dumperOperator!.map((x) => x.toJson())),
// //         "destinationStockpile": destinationStockpile == null
// //             ? []
// //             : List<dynamic>.from(destinationStockpile!.map((x) => x.toJson())),
// //         "destinationWaste": destinationWaste == null
// //             ? []
// //             : List<dynamic>.from(destinationWaste!.map((x) => x.toJson())),
// //       };
// // }

// // class Bench {
// //   String? id;
// //   String? pit;
// //   String? benchName;
// //   String? benchLocation;

// //   Bench({
// //     this.id,
// //     this.pit,
// //     this.benchName,
// //     this.benchLocation,
// //   });

// //   factory Bench.fromJson(Map<String, dynamic> json) => Bench(
// //         id: json["_id"],
// //         pit: json["pit"],
// //         benchName: json["benchName"],
// //         benchLocation: json["benchLocation"],
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "_id": id,
// //         "pit": pit,
// //         "benchName": benchName,
// //         "benchLocation": benchLocation,
// //       };
// // }

// // class Destination {
// //   String? id;
// //   String? destinationName;
// //   String? destinationLocation;

// //   Destination({
// //     this.id,
// //     this.destinationName,
// //     this.destinationLocation,
// //   });

// //   factory Destination.fromJson(Map<String, dynamic> json) => Destination(
// //         id: json["_id"],
// //         destinationName: json["destinationName"],
// //         destinationLocation: json["destinationLocation"],
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "_id": id,
// //         "destinationName": destinationName,
// //         "destinationLocation": destinationLocation,
// //       };
// // }

// // class Dumper {
// //   String? id;
// //   String? dumperNumber;

// //   Dumper({
// //     this.id,
// //     this.dumperNumber,
// //   });

// //   factory Dumper.fromJson(Map<String, dynamic> json) => Dumper(
// //         id: json["_id"],
// //         dumperNumber: json["dumperNumber"],
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "_id": id,
// //         "dumperNumber": dumperNumber,
// //       };
// // }

// // class Operator {
// //   String? id;
// //   String? operatorName;

// //   Operator({
// //     this.id,
// //     this.operatorName,
// //   });

// //   factory Operator.fromJson(Map<String, dynamic> json) => Operator(
// //         id: json["_id"],
// //         operatorName: json["operatorName"],
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "_id": id,
// //         "operatorName": operatorName,
// //       };
// // }

// // class Loading {
// //   String? id;
// //   String? unitId;

// //   Loading({
// //     this.id,
// //     this.unitId,
// //   });

// //   factory Loading.fromJson(Map<String, dynamic> json) => Loading(
// //         id: json["_id"],
// //         unitId: json["unitId"],
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "_id": id,
// //         "unitId": unitId,
// //       };
// // }

// // class Pit {
// //   String? id;
// //   String? pitCode;
// //   String? pitName;

// //   Pit({
// //     this.id,
// //     this.pitCode,
// //     this.pitName,
// //   });

// //   factory Pit.fromJson(Map<String, dynamic> json) => Pit(
// //         id: json["_id"],
// //         pitCode: json["pitCode"],
// //         pitName: json["pitName"],
// //       );

// //   Map<String, dynamic> toJson() => {
// //         "_id": id,
// //         "pitCode": pitCode,
// //         "pitName": pitName,
// //       };
// // }

// // To parse this JSON data, do
// //
// //     final initialFormModel = initialFormModelFromJson(jsonString);

// import 'dart:convert';

// InitialFormModel initialFormModelFromJson(String str) => InitialFormModel.fromJson(json.decode(str));

// String initialFormModelToJson(InitialFormModel data) => json.encode(data.toJson());

// class InitialFormModel {
//     String? message;
//     InitialFormData? data;

//     InitialFormModel({
//         this.message,
//         this.data,
//     });

//     factory InitialFormModel.fromJson(Map<String, dynamic> json) => InitialFormModel(
//         message: json["message"],
//         data: json["data"] == null ? null : InitialFormData.fromJson(json["data"]),
//     );

//     Map<String, dynamic> toJson() => {
//         "message": message,
//         "data": data?.toJson(),
//     };
// }

// class InitialFormData {
//     ShiftData? shiftData;
//     List<Bench>? bench;
//     List<Operator>? loadingOperator;
//     List<String>? material;
//     List<String>? subGrade;
//     List<String>? moistureContent;
//     List<Dumper>? dumper;
//     List<Operator>? dumperOperator;
//     List<Destination>? destinationStockpile;
//     List<Destination>? destinationWaste;

//     InitialFormData({
//         this.shiftData,
//         this.bench,
//         this.loadingOperator,
//         this.material,
//         this.subGrade,
//         this.moistureContent,
//         this.dumper,
//         this.dumperOperator,
//         this.destinationStockpile,
//         this.destinationWaste,
//     });

//     factory InitialFormData.fromJson(Map<String, dynamic> json) => InitialFormData(
//         shiftData: json["shiftData"] == null ? null : ShiftData.fromJson(json["shiftData"]),
//         bench: json["bench"] == null ? [] : List<Bench>.from(json["bench"]!.map((x) => Bench.fromJson(x))),
//         loadingOperator: json["loadingOperator"] == null ? [] : List<Operator>.from(json["loadingOperator"]!.map((x) => Operator.fromJson(x))),
//         material: json["material"] == null ? [] : List<String>.from(json["material"]!.map((x) => x)),
//         subGrade: json["subGrade"] == null ? [] : List<String>.from(json["subGrade"]!.map((x) => x)),
//         moistureContent: json["moistureContent"] == null ? [] : List<String>.from(json["moistureContent"]!.map((x) => x)),
//         dumper: json["dumper"] == null ? [] : List<Dumper>.from(json["dumper"]!.map((x) => Dumper.fromJson(x))),
//         dumperOperator: json["dumperOperator"] == null ? [] : List<Operator>.from(json["dumperOperator"]!.map((x) => Operator.fromJson(x))),
//         destinationStockpile: json["destinationStockpile"] == null ? [] : List<Destination>.from(json["destinationStockpile"]!.map((x) => Destination.fromJson(x))),
//         destinationWaste: json["destinationWaste"] == null ? [] : List<Destination>.from(json["destinationWaste"]!.map((x) => Destination.fromJson(x))),
//     );

//     Map<String, dynamic> toJson() => {
//         "shiftData": shiftData?.toJson(),
//         "bench": bench == null ? [] : List<dynamic>.from(bench!.map((x) => x.toJson())),
//         "loadingOperator": loadingOperator == null ? [] : List<dynamic>.from(loadingOperator!.map((x) => x.toJson())),
//         "material": material == null ? [] : List<dynamic>.from(material!.map((x) => x)),
//         "subGrade": subGrade == null ? [] : List<dynamic>.from(subGrade!.map((x) => x)),
//         "moistureContent": moistureContent == null ? [] : List<dynamic>.from(moistureContent!.map((x) => x)),
//         "dumper": dumper == null ? [] : List<dynamic>.from(dumper!.map((x) => x.toJson())),
//         "dumperOperator": dumperOperator == null ? [] : List<dynamic>.from(dumperOperator!.map((x) => x.toJson())),
//         "destinationStockpile": destinationStockpile == null ? [] : List<dynamic>.from(destinationStockpile!.map((x) => x.toJson())),
//         "destinationWaste": destinationWaste == null ? [] : List<dynamic>.from(destinationWaste!.map((x) => x.toJson())),
//     };
// }

// class Bench {
//     String? id;
//     String? pit;
//     String? benchName;
//     String? benchLocation;

//     Bench({
//         this.id,
//         this.pit,
//         this.benchName,
//         this.benchLocation,
//     });

//     factory Bench.fromJson(Map<String, dynamic> json) => Bench(
//         id: json["_id"],
//         pit: json["pit"],
//         benchName: json["benchName"],
//         benchLocation: json["benchLocation"],
//     );

//     Map<String, dynamic> toJson() => {
//         "_id": id,
//         "pit": pit,
//         "benchName": benchName,
//         "benchLocation": benchLocation,
//     };
// }

// class Destination {
//     String? id;
//     String? destinationName;
//     String? destinationLocation;

//     Destination({
//         this.id,
//         this.destinationName,
//         this.destinationLocation,
//     });

//     factory Destination.fromJson(Map<String, dynamic> json) => Destination(
//         id: json["_id"],
//         destinationName: json["destinationName"],
//         destinationLocation: json["destinationLocation"],
//     );

//     Map<String, dynamic> toJson() => {
//         "_id": id,
//         "destinationName": destinationName,
//         "destinationLocation": destinationLocation,
//     };
// }

// class Dumper {
//     String? id;
//     String? dumperNumber;
//     String? dumperCapacity;
//     String? corporation;
//     bool? status;
//     DateTime? createdAt;
//     DateTime? updatedAt;

//     Dumper({
//         this.id,
//         this.dumperNumber,
//         this.dumperCapacity,
//         this.corporation,
//         this.status,
//         this.createdAt,
//         this.updatedAt,
//     });

//     factory Dumper.fromJson(Map<String, dynamic> json) => Dumper(
//         id: json["_id"],
//         dumperNumber: json["dumperNumber"],
//         dumperCapacity: json["dumperCapacity"],
//         corporation: json["corporation"],
//         status: json["status"],
//         createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
//         updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
//     );

//     Map<String, dynamic> toJson() => {
//         "_id": id,
//         "dumperNumber": dumperNumber,
//         "dumperCapacity": dumperCapacity,
//         "corporation": corporation,
//         "status": status,
//         "createdAt": createdAt?.toIso8601String(),
//         "updatedAt": updatedAt?.toIso8601String(),
//     };
// }

// class Operator {
//     String? id;
//     String? operatorName;

//     Operator({
//         this.id,
//         this.operatorName,
//     });

//     factory Operator.fromJson(Map<String, dynamic> json) => Operator(
//         id: json["_id"],
//         operatorName: json["operatorName"],
//     );

//     Map<String, dynamic> toJson() => {
//         "_id": id,
//         "operatorName": operatorName,
//     };
// }

// class ShiftData {
//     String? id;
//     String? section;
//     LoadingUnit? loadingUnit;
//     Pit? pit;

//     ShiftData({
//         this.id,
//         this.section,
//         this.loadingUnit,
//         this.pit,
//     });

//     factory ShiftData.fromJson(Map<String, dynamic> json) => ShiftData(
//         id: json["_id"],
//         section: json["section"],
//         loadingUnit: json["loadingUnit"] == null ? null : LoadingUnit.fromJson(json["loadingUnit"]),
//         pit: json["pit"] == null ? null : Pit.fromJson(json["pit"]),
//     );

//     Map<String, dynamic> toJson() => {
//         "_id": id,
//         "section": section,
//         "loadingUnit": loadingUnit?.toJson(),
//         "pit": pit?.toJson(),
//     };
// }

// class LoadingUnit {
//     String? id;
//     String? unitId;

//     LoadingUnit({
//         this.id,
//         this.unitId,
//     });

//     factory LoadingUnit.fromJson(Map<String, dynamic> json) => LoadingUnit(
//         id: json["_id"],
//         unitId: json["unitId"],
//     );

//     Map<String, dynamic> toJson() => {
//         "_id": id,
//         "unitId": unitId,
//     };
// }

// class Pit {
//     String? id;
//     String? pitName;

//     Pit({
//         this.id,
//         this.pitName,
//     });

//     factory Pit.fromJson(Map<String, dynamic> json) => Pit(
//         id: json["_id"],
//         pitName: json["pitName"],
//     );

//     Map<String, dynamic> toJson() => {
//         "_id": id,
//         "pitName": pitName,
//     };
// }

// To parse this JSON data, do
//
//     final initialFormModel = initialFormModelFromJson(jsonString);

// To parse this JSON data, do
//
//     final initialFormModel = initialFormModelFromJson(jsonString);

import 'dart:convert';

InitialFormModel initialFormModelFromJson(String str) =>
    InitialFormModel.fromJson(json.decode(str));

String initialFormModelToJson(InitialFormModel data) =>
    json.encode(data.toJson());

class InitialFormModel {
  String? message;
  InitialFormData? data;

  InitialFormModel({
    this.message,
    this.data,
  });

  factory InitialFormModel.fromJson(Map<String, dynamic> json) =>
      InitialFormModel(
        message: json["message"],
        data: json["data"] == null
            ? null
            : InitialFormData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class InitialFormData {
  ShiftData? shiftData;
  List<Bench>? bench;
  List<Operator>? loadingOperator;
  List<String>? material;
  List<String>? subGrade;
  List<String>? moistureContent;
  List<Dumper>? dumper;
  List<Plant>? plants;
  List<Operator>? dumperOperator;
  List<Destination>? destinationStockpile;
  List<Destination>? destinationWaste;
  List<Destination>? destination;

  InitialFormData({
    this.shiftData,
    this.bench,
    this.loadingOperator,
    this.material,
    this.subGrade,
    this.moistureContent,
    this.dumper,
    this.plants,
    this.dumperOperator,
    this.destinationStockpile,
    this.destinationWaste,
    this.destination,
  });

  factory InitialFormData.fromJson(Map<String, dynamic> json) =>
      InitialFormData(
        shiftData: json["shiftData"] == null
            ? null
            : ShiftData.fromJson(json["shiftData"]),
        bench: json["bench"] == null
            ? []
            : List<Bench>.from(json["bench"]!.map((x) => Bench.fromJson(x))),
        loadingOperator: json["loadingOperator"] == null
            ? []
            : List<Operator>.from(
                json["loadingOperator"]!.map((x) => Operator.fromJson(x))),
        material: json["material"] == null
            ? []
            : List<String>.from(json["material"]!.map((x) => x)),
        subGrade: json["subGrade"] == null
            ? []
            : List<String>.from(json["subGrade"]!.map((x) => x)),
        moistureContent: json["moistureContent"] == null
            ? []
            : List<String>.from(json["moistureContent"]!.map((x) => x)),
        dumper: json["dumper"] == null
            ? []
            : List<Dumper>.from(json["dumper"]!.map((x) => Dumper.fromJson(x))),
        plants: json["plants"] == null
            ? []
            : List<Plant>.from(json["plants"]!.map((x) => Plant.fromJson(x))),
        dumperOperator: json["dumperOperator"] == null
            ? []
            : List<Operator>.from(
                json["dumperOperator"]!.map((x) => Operator.fromJson(x))),
        destinationStockpile: json["destinationStockpile"] == null
            ? []
            : List<Destination>.from(json["destinationStockpile"]!
                .map((x) => Destination.fromJson(x))),
        destinationWaste: json["destinationWaste"] == null
            ? []
            : List<Destination>.from(
                json["destinationWaste"]!.map((x) => Destination.fromJson(x))),
        destination: json["destination"] == null
            ? []
            : List<Destination>.from(
                json["destination"]!.map((x) => Destination.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "shiftData": shiftData?.toJson(),
        "bench": bench == null
            ? []
            : List<dynamic>.from(bench!.map((x) => x.toJson())),
        "loadingOperator": loadingOperator == null
            ? []
            : List<dynamic>.from(loadingOperator!.map((x) => x.toJson())),
        "material":
            material == null ? [] : List<dynamic>.from(material!.map((x) => x)),
        "subGrade":
            subGrade == null ? [] : List<dynamic>.from(subGrade!.map((x) => x)),
        "moistureContent": moistureContent == null
            ? []
            : List<dynamic>.from(moistureContent!.map((x) => x)),
        "dumper": dumper == null
            ? []
            : List<dynamic>.from(dumper!.map((x) => x.toJson())),
        "plants": plants == null
            ? []
            : List<dynamic>.from(plants!.map((x) => x.toJson())),
        "dumperOperator": dumperOperator == null
            ? []
            : List<dynamic>.from(dumperOperator!.map((x) => x.toJson())),
        "destinationStockpile": destinationStockpile == null
            ? []
            : List<dynamic>.from(destinationStockpile!.map((x) => x.toJson())),
        "destinationWaste": destinationWaste == null
            ? []
            : List<dynamic>.from(destinationWaste!.map((x) => x.toJson())),
        "destination": destination == null
            ? []
            : List<dynamic>.from(destination!.map((x) => x.toJson())),
      };
}

class Bench {
  String? id;
  String? pit;
  String? benchName;
  String? benchLocation;

  Bench({
    this.id,
    this.pit,
    this.benchName,
    this.benchLocation,
  });

  factory Bench.fromJson(Map<String, dynamic> json) => Bench(
        id: json["_id"],
        pit: json["pit"],
        benchName: json["benchName"],
        benchLocation: json["benchLocation"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "pit": pit,
        "benchName": benchName,
        "benchLocation": benchLocation,
      };
}

class Destination {
  String? id;
  String? destinationName;
  String? destinationLocation;
  String? plantName;

  Destination({
    this.id,
    this.destinationName,
    this.destinationLocation,
    this.plantName,
  });

  factory Destination.fromJson(Map<String, dynamic> json) => Destination(
        id: json["_id"],
        destinationName: json["destinationName"],
        destinationLocation: json["destinationLocation"],
        plantName: json["plantName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "destinationName": destinationName,
        "destinationLocation": destinationLocation,
        "plantName": plantName,
      };
}

class Dumper {
  String? id;
  String? dumperNumber;
  dynamic dumperCapacity;
  dynamic corporation;
  dynamic status;
  dynamic createdAt;
  dynamic updatedAt;

  Dumper({
    this.id,
    this.dumperNumber,
    this.dumperCapacity,
    this.corporation,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Dumper.fromJson(Map<String, dynamic> json) => Dumper(
        id: json["_id"],
        dumperNumber: json["dumperNumber"],
        dumperCapacity: json["dumperCapacity"],
        corporation: json["corporation"],
        status: json["status"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "dumperNumber": dumperNumber,
        "dumperCapacity": dumperCapacity,
        "corporation": corporation,
        "status": status,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
      };
}

class Operator {
  String? id;
  String? operatorName;

  Operator({
    this.id,
    this.operatorName,
  });

  factory Operator.fromJson(Map<String, dynamic> json) => Operator(
        id: json["_id"],
        operatorName: json["operatorName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "operatorName": operatorName,
      };
}

class Plant {
  String? id;
  String? plantName;

  Plant({
    this.id,
    this.plantName,
  });

  factory Plant.fromJson(Map<String, dynamic> json) => Plant(
        id: json["_id"],
        plantName: json["plantName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "plantName": plantName,
      };
}

class ShiftData {
  String? id;
  String? section;
  LoadingUnit? loadingUnit;
  Pit? pit;
  String? shiftName;

  ShiftData({
    this.id,
    this.section,
    this.loadingUnit,
    this.pit,
    this.shiftName,
  });

  factory ShiftData.fromJson(Map<String, dynamic> json) => ShiftData(
        id: json["_id"],
        section: json["section"],
        loadingUnit: json["loadingUnit"] == null
            ? null
            : LoadingUnit.fromJson(json["loadingUnit"]),
        pit: json["pit"] == null ? null : Pit.fromJson(json["pit"]),
        shiftName: json["shiftName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "section": section,
        "loadingUnit": loadingUnit?.toJson(),
        "pit": pit?.toJson(),
        "shiftName": shiftName,
      };
}

class LoadingUnit {
  String? id;
  String? unitId;

  LoadingUnit({
    this.id,
    this.unitId,
  });

  factory LoadingUnit.fromJson(Map<String, dynamic> json) => LoadingUnit(
        id: json["_id"],
        unitId: json["unitId"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "unitId": unitId,
      };
}

class Pit {
  String? id;
  String? pitName;

  Pit({
    this.id,
    this.pitName,
  });

  factory Pit.fromJson(Map<String, dynamic> json) => Pit(
        id: json["_id"],
        pitName: json["pitName"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "pitName": pitName,
      };
}
