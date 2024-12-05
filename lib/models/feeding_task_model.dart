import 'pre_feeding_data_model.dart';
import 'shift_predata_model.dart';

class FeedingTaskModel {
  Loading? loading;
  LoadingUnit? loadingUnitData;
  PlantId? plantId;
  StockpileId? stockpile;
  LoadingOperator? loadingOperator;
  String? loadingStartTime;
  DumperOperator? dumperOperator;
  Dumper? dumper;
  String? minerals;
  String? weight;
  String? id;
  Pit? pitId;
  String? shift;
  String? section;

  FeedingTaskModel(
      {this.loading,
      this.plantId,
      this.loadingUnitData,
      this.stockpile,
      this.loadingOperator,
      this.loadingStartTime,
      this.dumperOperator,
      this.dumper,
      this.minerals,
      this.weight,
      this.id,
      this.shift,
      this.section,
      this.pitId});

  FeedingTaskModel copyWith(
          {Loading? loading,
          LoadingUnit? loadingUnitData,
          PlantId? plantId,
          StockpileId? stockpile,
          LoadingOperator? loadingOperator,
          String? loadingStartTime,
          DumperOperator? dumperOperator,
          Dumper? dumper,
          String? minerals,
          String? weight,
          String? id,
          String? shift,
          String? section,
          Pit? pitId}) =>
      FeedingTaskModel(
          loading: loading ?? this.loading,
          loadingUnitData: loadingUnitData ?? this.loadingUnitData,
          plantId: plantId ?? this.plantId,
          stockpile: stockpile ?? this.stockpile,
          loadingOperator: loadingOperator ?? this.loadingOperator,
          loadingStartTime: loadingStartTime ?? this.loadingStartTime,
          dumperOperator: dumperOperator ?? this.dumperOperator,
          dumper: dumper ?? this.dumper,
          minerals: minerals ?? this.minerals,
          weight: weight ?? this.weight,
          id: id ?? this.id,
          section: section ?? this.section,
          shift: shift ?? this.shift,
          pitId: pitId ?? this.pitId);
}
