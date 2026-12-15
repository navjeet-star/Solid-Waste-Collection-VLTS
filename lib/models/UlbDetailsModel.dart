import 'Attendance.dart';
import 'dart:convert';

/// ulb_id : 248449
/// ulb_name : "Almora"
/// ulb_type_id : 4
/// ulb_type_name : "Nagar Nigam"
/// score : 0
/// route_coverage_pct : 0.00
/// total_assigned_route_km : 0.00
/// total_matched_route_km : 0.00
/// uncovered_route_km : 0.00
/// wards_registered : 40
/// ward_target : 40
/// total_wards : 40
/// wards_covered : 0
/// wards_not_covered : 0
/// vehicles_reached_ward : 0
/// vehicles_not_reached_ward : 0
/// d2d_vehicles_registered : 6
/// d2d_vehicle_target : 8
/// total_vehicles : 7
/// total_vehicle_target : 8
/// active_vehicles : 0
/// not_reporting : 7
/// vehicles_never_sent_data : 0
/// total_employees : 141
/// sanitary_inspector_count : 1
/// sanitary_inspectors_registered : 1
/// sanitary_inspector_target : 1
/// environment_supervisor_count : 10
/// environment_supervisors_registered : 10
/// environment_supervisor_target : 10
/// sanitary_worker_count : 119
/// sanitary_workers_registered : 119
/// sanitary_worker_target : 130
/// driver_count : 7
/// drivers_registered : 7
/// driver_target : 7
/// helper_count : 4
/// helpers_registered : 4
/// helper_target : 14
/// attendance : [{"present_count":"0","absent_count":"0","leave_count":"0","not_marked_count":"130","present_percentage":"0.00","absent_percentage":"0.00","leave_percentage":"0.00","not_marked_percentage":"100.00"}]

UlbDetailsModel ulbDetailsModelFromJson(String str) => UlbDetailsModel.fromJson(json.decode(str));
String ulbDetailsModelToJson(UlbDetailsModel data) => json.encode(data.toJson());
class UlbDetailsModel {
  UlbDetailsModel({
      num? ulbId, 
      String? ulbName, 
      num? ulbTypeId, 
      String? ulbTypeName, 
      num? score, 
      num? routeCoveragePct, 
      num? totalAssignedRouteKm, 
      num? totalMatchedRouteKm, 
      num? uncoveredRouteKm, 
      num? wardsRegistered, 
      num? wardTarget, 
      num? totalWards, 
      num? wardsCovered, 
      num? wardsNotCovered, 
      num? vehiclesReachedWard, 
      num? vehiclesNotReachedWard, 
      num? d2dVehiclesRegistered, 
      num? d2dVehicleTarget, 
      num? totalVehicles, 
      num? totalVehicleTarget, 
      num? activeVehicles, 
      num? notReporting, 
      num? vehiclesNeverSentData, 
      num? totalEmployees, 
      num? sanitaryInspectorCount, 
      num? sanitaryInspectorsRegistered, 
      num? sanitaryInspectorTarget, 
      num? environmentSupervisorCount, 
      num? environmentSupervisorsRegistered, 
      num? environmentSupervisorTarget, 
      num? sanitaryWorkerCount, 
      num? sanitaryWorkersRegistered, 
      num? sanitaryWorkerTarget, 
      num? driverCount, 
      num? driversRegistered, 
      num? driverTarget, 
      num? helperCount, 
      num? helpersRegistered, 
      num? helperTarget, 
      List<Attendance>? attendance,}){
    _ulbId = ulbId;
    _ulbName = ulbName;
    _ulbTypeId = ulbTypeId;
    _ulbTypeName = ulbTypeName;
    _score = score;
    _routeCoveragePct = routeCoveragePct;
    _totalAssignedRouteKm = totalAssignedRouteKm;
    _totalMatchedRouteKm = totalMatchedRouteKm;
    _uncoveredRouteKm = uncoveredRouteKm;
    _wardsRegistered = wardsRegistered;
    _wardTarget = wardTarget;
    _totalWards = totalWards;
    _wardsCovered = wardsCovered;
    _wardsNotCovered = wardsNotCovered;
    _vehiclesReachedWard = vehiclesReachedWard;
    _vehiclesNotReachedWard = vehiclesNotReachedWard;
    _d2dVehiclesRegistered = d2dVehiclesRegistered;
    _d2dVehicleTarget = d2dVehicleTarget;
    _totalVehicles = totalVehicles;
    _totalVehicleTarget = totalVehicleTarget;
    _activeVehicles = activeVehicles;
    _notReporting = notReporting;
    _vehiclesNeverSentData = vehiclesNeverSentData;
    _totalEmployees = totalEmployees;
    _sanitaryInspectorCount = sanitaryInspectorCount;
    _sanitaryInspectorsRegistered = sanitaryInspectorsRegistered;
    _sanitaryInspectorTarget = sanitaryInspectorTarget;
    _environmentSupervisorCount = environmentSupervisorCount;
    _environmentSupervisorsRegistered = environmentSupervisorsRegistered;
    _environmentSupervisorTarget = environmentSupervisorTarget;
    _sanitaryWorkerCount = sanitaryWorkerCount;
    _sanitaryWorkersRegistered = sanitaryWorkersRegistered;
    _sanitaryWorkerTarget = sanitaryWorkerTarget;
    _driverCount = driverCount;
    _driversRegistered = driversRegistered;
    _driverTarget = driverTarget;
    _helperCount = helperCount;
    _helpersRegistered = helpersRegistered;
    _helperTarget = helperTarget;
    _attendance = attendance;
}

  UlbDetailsModel.fromJson(dynamic json) {
    if (json is! Map) return;
    _ulbId = json['ulb_id'];
    _ulbName = json['ulb_name']?.toString();
    _ulbTypeId = json['ulb_type_id'];
    _ulbTypeName = json['ulb_type_name'];
    _score = json['score'];
    _routeCoveragePct = json['route_coverage_pct'];
    _totalAssignedRouteKm = json['total_assigned_route_km'];
    _totalMatchedRouteKm = json['total_matched_route_km'];
    _uncoveredRouteKm = json['uncovered_route_km'];
    _wardsRegistered = json['wards_registered'];
    _wardTarget = json['ward_target'];
    _totalWards = json['total_wards'];
    _wardsCovered = json['wards_covered'];
    _wardsNotCovered = json['wards_not_covered'];
    _vehiclesReachedWard = json['vehicles_reached_ward'];
    _vehiclesNotReachedWard = json['vehicles_not_reached_ward'];
    _d2dVehiclesRegistered = json['d2d_vehicles_registered'];
    _d2dVehicleTarget = json['d2d_vehicle_target'];
    _totalVehicles = json['total_vehicles'];
    _totalVehicleTarget = json['total_vehicle_target'];
    _activeVehicles = json['active_vehicles'];
    _notReporting = json['not_reporting'];
    _vehiclesNeverSentData = json['vehicles_never_sent_data'];
    _totalEmployees = json['total_employees'];
    _sanitaryInspectorCount = json['sanitary_inspector_count'];
    _sanitaryInspectorsRegistered = json['sanitary_inspectors_registered'];
    _sanitaryInspectorTarget = json['sanitary_inspector_target'];
    _environmentSupervisorCount = json['environment_supervisor_count'];
    _environmentSupervisorsRegistered = json['environment_supervisors_registered'];
    _environmentSupervisorTarget = json['environment_supervisor_target'];
    _sanitaryWorkerCount = json['sanitary_worker_count'];
    _sanitaryWorkersRegistered = json['sanitary_workers_registered'];
    _sanitaryWorkerTarget = json['sanitary_worker_target'];
    _driverCount = json['driver_count'];
    _driversRegistered = json['drivers_registered'];
    _driverTarget = json['driver_target'];
    _helperCount = json['helper_count'];
    _helpersRegistered = json['helpers_registered'];
    _helperTarget = json['helper_target'];
    if (json['attendance'] != null) {
      _attendance = [];
      json['attendance'].forEach((v) {
        _attendance?.add(Attendance.fromJson(v));
      });
    }
  }
  num? _ulbId;
  String? _ulbName;
  num? _ulbTypeId;
  String? _ulbTypeName;
  num? _score;
  num? _routeCoveragePct;
  num? _totalAssignedRouteKm;
  num? _totalMatchedRouteKm;
  num? _uncoveredRouteKm;
  num? _wardsRegistered;
  num? _wardTarget;
  num? _totalWards;
  num? _wardsCovered;
  num? _wardsNotCovered;
  num? _vehiclesReachedWard;
  num? _vehiclesNotReachedWard;
  num? _d2dVehiclesRegistered;
  num? _d2dVehicleTarget;
  num? _totalVehicles;
  num? _totalVehicleTarget;
  num? _activeVehicles;
  num? _notReporting;
  num? _vehiclesNeverSentData;
  num? _totalEmployees;
  num? _sanitaryInspectorCount;
  num? _sanitaryInspectorsRegistered;
  num? _sanitaryInspectorTarget;
  num? _environmentSupervisorCount;
  num? _environmentSupervisorsRegistered;
  num? _environmentSupervisorTarget;
  num? _sanitaryWorkerCount;
  num? _sanitaryWorkersRegistered;
  num? _sanitaryWorkerTarget;
  num? _driverCount;
  num? _driversRegistered;
  num? _driverTarget;
  num? _helperCount;
  num? _helpersRegistered;
  num? _helperTarget;
  List<Attendance>? _attendance;
UlbDetailsModel copyWith({  num? ulbId,
  String? ulbName,
  num? ulbTypeId,
  String? ulbTypeName,
  num? score,
  num? routeCoveragePct,
  num? totalAssignedRouteKm,
  num? totalMatchedRouteKm,
  num? uncoveredRouteKm,
  num? wardsRegistered,
  num? wardTarget,
  num? totalWards,
  num? wardsCovered,
  num? wardsNotCovered,
  num? vehiclesReachedWard,
  num? vehiclesNotReachedWard,
  num? d2dVehiclesRegistered,
  num? d2dVehicleTarget,
  num? totalVehicles,
  num? totalVehicleTarget,
  num? activeVehicles,
  num? notReporting,
  num? vehiclesNeverSentData,
  num? totalEmployees,
  num? sanitaryInspectorCount,
  num? sanitaryInspectorsRegistered,
  num? sanitaryInspectorTarget,
  num? environmentSupervisorCount,
  num? environmentSupervisorsRegistered,
  num? environmentSupervisorTarget,
  num? sanitaryWorkerCount,
  num? sanitaryWorkersRegistered,
  num? sanitaryWorkerTarget,
  num? driverCount,
  num? driversRegistered,
  num? driverTarget,
  num? helperCount,
  num? helpersRegistered,
  num? helperTarget,
  List<Attendance>? attendance,
}) => UlbDetailsModel(  ulbId: ulbId ?? _ulbId,
  ulbName: ulbName ?? _ulbName,
  ulbTypeId: ulbTypeId ?? _ulbTypeId,
  ulbTypeName: ulbTypeName ?? _ulbTypeName,
  score: score ?? _score,
  routeCoveragePct: routeCoveragePct ?? _routeCoveragePct,
  totalAssignedRouteKm: totalAssignedRouteKm ?? _totalAssignedRouteKm,
  totalMatchedRouteKm: totalMatchedRouteKm ?? _totalMatchedRouteKm,
  uncoveredRouteKm: uncoveredRouteKm ?? _uncoveredRouteKm,
  wardsRegistered: wardsRegistered ?? _wardsRegistered,
  wardTarget: wardTarget ?? _wardTarget,
  totalWards: totalWards ?? _totalWards,
  wardsCovered: wardsCovered ?? _wardsCovered,
  wardsNotCovered: wardsNotCovered ?? _wardsNotCovered,
  vehiclesReachedWard: vehiclesReachedWard ?? _vehiclesReachedWard,
  vehiclesNotReachedWard: vehiclesNotReachedWard ?? _vehiclesNotReachedWard,
  d2dVehiclesRegistered: d2dVehiclesRegistered ?? _d2dVehiclesRegistered,
  d2dVehicleTarget: d2dVehicleTarget ?? _d2dVehicleTarget,
  totalVehicles: totalVehicles ?? _totalVehicles,
  totalVehicleTarget: totalVehicleTarget ?? _totalVehicleTarget,
  activeVehicles: activeVehicles ?? _activeVehicles,
  notReporting: notReporting ?? _notReporting,
  vehiclesNeverSentData: vehiclesNeverSentData ?? _vehiclesNeverSentData,
  totalEmployees: totalEmployees ?? _totalEmployees,
  sanitaryInspectorCount: sanitaryInspectorCount ?? _sanitaryInspectorCount,
  sanitaryInspectorsRegistered: sanitaryInspectorsRegistered ?? _sanitaryInspectorsRegistered,
  sanitaryInspectorTarget: sanitaryInspectorTarget ?? _sanitaryInspectorTarget,
  environmentSupervisorCount: environmentSupervisorCount ?? _environmentSupervisorCount,
  environmentSupervisorsRegistered: environmentSupervisorsRegistered ?? _environmentSupervisorsRegistered,
  environmentSupervisorTarget: environmentSupervisorTarget ?? _environmentSupervisorTarget,
  sanitaryWorkerCount: sanitaryWorkerCount ?? _sanitaryWorkerCount,
  sanitaryWorkersRegistered: sanitaryWorkersRegistered ?? _sanitaryWorkersRegistered,
  sanitaryWorkerTarget: sanitaryWorkerTarget ?? _sanitaryWorkerTarget,
  driverCount: driverCount ?? _driverCount,
  driversRegistered: driversRegistered ?? _driversRegistered,
  driverTarget: driverTarget ?? _driverTarget,
  helperCount: helperCount ?? _helperCount,
  helpersRegistered: helpersRegistered ?? _helpersRegistered,
  helperTarget: helperTarget ?? _helperTarget,
  attendance: attendance ?? _attendance,
);
  num? get ulbId => _ulbId;
  String? get ulbName => _ulbName;
  num? get ulbTypeId => _ulbTypeId;
  String? get ulbTypeName => _ulbTypeName;
  num? get score => _score;
  num? get routeCoveragePct => _routeCoveragePct;
  num? get totalAssignedRouteKm => _totalAssignedRouteKm;
  num? get totalMatchedRouteKm => _totalMatchedRouteKm;
  num? get uncoveredRouteKm => _uncoveredRouteKm;
  num? get wardsRegistered => _wardsRegistered;
  num? get wardTarget => _wardTarget;
  num? get totalWards => _totalWards;
  num? get wardsCovered => _wardsCovered;
  num? get wardsNotCovered => _wardsNotCovered;
  num? get vehiclesReachedWard => _vehiclesReachedWard;
  num? get vehiclesNotReachedWard => _vehiclesNotReachedWard;
  num? get d2dVehiclesRegistered => _d2dVehiclesRegistered;
  num? get d2dVehicleTarget => _d2dVehicleTarget;
  num? get totalVehicles => _totalVehicles;
  num? get totalVehicleTarget => _totalVehicleTarget;
  num? get activeVehicles => _activeVehicles;
  num? get notReporting => _notReporting;
  num? get vehiclesNeverSentData => _vehiclesNeverSentData;
  num? get totalEmployees => _totalEmployees;
  num? get sanitaryInspectorCount => _sanitaryInspectorCount;
  num? get sanitaryInspectorsRegistered => _sanitaryInspectorsRegistered;
  num? get sanitaryInspectorTarget => _sanitaryInspectorTarget;
  num? get environmentSupervisorCount => _environmentSupervisorCount;
  num? get environmentSupervisorsRegistered => _environmentSupervisorsRegistered;
  num? get environmentSupervisorTarget => _environmentSupervisorTarget;
  num? get sanitaryWorkerCount => _sanitaryWorkerCount;
  num? get sanitaryWorkersRegistered => _sanitaryWorkersRegistered;
  num? get sanitaryWorkerTarget => _sanitaryWorkerTarget;
  num? get driverCount => _driverCount;
  num? get driversRegistered => _driversRegistered;
  num? get driverTarget => _driverTarget;
  num? get helperCount => _helperCount;
  num? get helpersRegistered => _helpersRegistered;
  num? get helperTarget => _helperTarget;
  List<Attendance>? get attendance => _attendance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ulb_id'] = _ulbId;
    map['ulb_name'] = _ulbName;
    map['ulb_type_id'] = _ulbTypeId;
    map['ulb_type_name'] = _ulbTypeName;
    map['score'] = _score;
    map['route_coverage_pct'] = _routeCoveragePct;
    map['total_assigned_route_km'] = _totalAssignedRouteKm;
    map['total_matched_route_km'] = _totalMatchedRouteKm;
    map['uncovered_route_km'] = _uncoveredRouteKm;
    map['wards_registered'] = _wardsRegistered;
    map['ward_target'] = _wardTarget;
    map['total_wards'] = _totalWards;
    map['wards_covered'] = _wardsCovered;
    map['wards_not_covered'] = _wardsNotCovered;
    map['vehicles_reached_ward'] = _vehiclesReachedWard;
    map['vehicles_not_reached_ward'] = _vehiclesNotReachedWard;
    map['d2d_vehicles_registered'] = _d2dVehiclesRegistered;
    map['d2d_vehicle_target'] = _d2dVehicleTarget;
    map['total_vehicles'] = _totalVehicles;
    map['total_vehicle_target'] = _totalVehicleTarget;
    map['active_vehicles'] = _activeVehicles;
    map['not_reporting'] = _notReporting;
    map['vehicles_never_sent_data'] = _vehiclesNeverSentData;
    map['total_employees'] = _totalEmployees;
    map['sanitary_inspector_count'] = _sanitaryInspectorCount;
    map['sanitary_inspectors_registered'] = _sanitaryInspectorsRegistered;
    map['sanitary_inspector_target'] = _sanitaryInspectorTarget;
    map['environment_supervisor_count'] = _environmentSupervisorCount;
    map['environment_supervisors_registered'] = _environmentSupervisorsRegistered;
    map['environment_supervisor_target'] = _environmentSupervisorTarget;
    map['sanitary_worker_count'] = _sanitaryWorkerCount;
    map['sanitary_workers_registered'] = _sanitaryWorkersRegistered;
    map['sanitary_worker_target'] = _sanitaryWorkerTarget;
    map['driver_count'] = _driverCount;
    map['drivers_registered'] = _driversRegistered;
    map['driver_target'] = _driverTarget;
    map['helper_count'] = _helperCount;
    map['helpers_registered'] = _helpersRegistered;
    map['helper_target'] = _helperTarget;
    if (_attendance != null) {
      map['attendance'] = _attendance?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}