import 'Attendance.dart';
import 'dart:convert';

/// ulb_id : ""
/// ulb_name : ""
/// ulb_type_id : ""
/// ulb_type_name : ""
/// score : ""
/// total_wards : ""
/// wards_registered : ""
/// ward_target : ""
/// wards_covered : ""
/// wards_not_covered : ""
/// vehicles_reached_ward : ""
/// vehicles_not_reached_ward : ""
/// route_coverage_pct : ""
/// total_assigned_route_km : ""
/// total_matched_route_km : ""
/// uncovered_route_km : ""
/// d2d_vehicles_registered : ""
/// d2d_vehicle_target : ""
/// total_vehicles : ""
/// total_vehicle_target : ""
/// active_vehicles : ""
/// not_reporting : ""
/// vehicles_never_sent_data : ""
/// total_employee : ""
/// total_employees : ""
/// sanitary_inspector_count : ""
/// sanitary_inspectors_registered : ""
/// sanitary_inspector_target : ""
/// environment_supervisor_count : ""
/// environment_supervisors_registered : ""
/// environment_supervisor_target : ""
/// sanitary_worker_count : ""
/// sanitary_workers_registered : ""
/// sanitary_worker_target : ""
/// driver_count : ""
/// drivers_registered : ""
/// driver_target : ""
/// helper_count : ""
/// helpers_registered : ""
/// helper_target : ""
/// attendance : [{"present_count":"","absent_count":"","leave_count":"","not_marked_count":"","present_percentage":"","absent_percentage":"","leave_percentage":"","not_marked_percentage":""}]

UlbDetailsModel ulbDetailsModelFromJson(String str) => UlbDetailsModel.fromJson(json.decode(str));
String ulbDetailsModelToJson(UlbDetailsModel data) => json.encode(data.toJson());
class UlbDetailsModel {
  UlbDetailsModel({
      String? ulbId, 
      String? ulbName, 
      String? ulbTypeId, 
      String? ulbTypeName, 
      String? score, 
      String? totalWards, 
      String? wardsRegistered, 
      String? wardTarget, 
      String? wardsCovered, 
      String? wardsNotCovered, 
      String? vehiclesReachedWard, 
      String? vehiclesNotReachedWard, 
      String? routeCoveragePct, 
      String? totalAssignedRouteKm, 
      String? totalMatchedRouteKm, 
      String? uncoveredRouteKm, 
      String? d2dVehiclesRegistered, 
      String? d2dVehicleTarget, 
      String? totalVehicles, 
      String? totalVehicleTarget, 
      String? activeVehicles, 
      String? notReporting, 
      String? vehiclesNeverSentData, 
      String? totalEmployee, 
      String? totalEmployees, 
      String? sanitaryInspectorCount, 
      String? sanitaryInspectorsRegistered, 
      String? sanitaryInspectorTarget, 
      String? environmentSupervisorCount, 
      String? environmentSupervisorsRegistered, 
      String? environmentSupervisorTarget, 
      String? sanitaryWorkerCount, 
      String? sanitaryWorkersRegistered, 
      String? sanitaryWorkerTarget, 
      String? driverCount, 
      String? driversRegistered, 
      String? driverTarget, 
      String? helperCount, 
      String? helpersRegistered, 
      String? helperTarget, 
      List<Attendance>? attendance,}){
    _ulbId = ulbId;
    _ulbName = ulbName;
    _ulbTypeId = ulbTypeId;
    _ulbTypeName = ulbTypeName;
    _score = score;
    _totalWards = totalWards;
    _wardsRegistered = wardsRegistered;
    _wardTarget = wardTarget;
    _wardsCovered = wardsCovered;
    _wardsNotCovered = wardsNotCovered;
    _vehiclesReachedWard = vehiclesReachedWard;
    _vehiclesNotReachedWard = vehiclesNotReachedWard;
    _routeCoveragePct = routeCoveragePct;
    _totalAssignedRouteKm = totalAssignedRouteKm;
    _totalMatchedRouteKm = totalMatchedRouteKm;
    _uncoveredRouteKm = uncoveredRouteKm;
    _d2dVehiclesRegistered = d2dVehiclesRegistered;
    _d2dVehicleTarget = d2dVehicleTarget;
    _totalVehicles = totalVehicles;
    _totalVehicleTarget = totalVehicleTarget;
    _activeVehicles = activeVehicles;
    _notReporting = notReporting;
    _vehiclesNeverSentData = vehiclesNeverSentData;
    _totalEmployee = totalEmployee;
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
    _ulbId = json['ulb_id'];
    _ulbName = json['ulb_name'];
    _ulbTypeId = json['ulb_type_id'];
    _ulbTypeName = json['ulb_type_name'];
    _score = json['score'];
    _totalWards = json['total_wards'];
    _wardsRegistered = json['wards_registered'];
    _wardTarget = json['ward_target'];
    _wardsCovered = json['wards_covered'];
    _wardsNotCovered = json['wards_not_covered'];
    _vehiclesReachedWard = json['vehicles_reached_ward'];
    _vehiclesNotReachedWard = json['vehicles_not_reached_ward'];
    _routeCoveragePct = json['route_coverage_pct'];
    _totalAssignedRouteKm = json['total_assigned_route_km'];
    _totalMatchedRouteKm = json['total_matched_route_km'];
    _uncoveredRouteKm = json['uncovered_route_km'];
    _d2dVehiclesRegistered = json['d2d_vehicles_registered'];
    _d2dVehicleTarget = json['d2d_vehicle_target'];
    _totalVehicles = json['total_vehicles'];
    _totalVehicleTarget = json['total_vehicle_target'];
    _activeVehicles = json['active_vehicles'];
    _notReporting = json['not_reporting'];
    _vehiclesNeverSentData = json['vehicles_never_sent_data'];
    _totalEmployee = json['total_employee'];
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
  String? _ulbId;
  String? _ulbName;
  String? _ulbTypeId;
  String? _ulbTypeName;
  String? _score;
  String? _totalWards;
  String? _wardsRegistered;
  String? _wardTarget;
  String? _wardsCovered;
  String? _wardsNotCovered;
  String? _vehiclesReachedWard;
  String? _vehiclesNotReachedWard;
  String? _routeCoveragePct;
  String? _totalAssignedRouteKm;
  String? _totalMatchedRouteKm;
  String? _uncoveredRouteKm;
  String? _d2dVehiclesRegistered;
  String? _d2dVehicleTarget;
  String? _totalVehicles;
  String? _totalVehicleTarget;
  String? _activeVehicles;
  String? _notReporting;
  String? _vehiclesNeverSentData;
  String? _totalEmployee;
  String? _totalEmployees;
  String? _sanitaryInspectorCount;
  String? _sanitaryInspectorsRegistered;
  String? _sanitaryInspectorTarget;
  String? _environmentSupervisorCount;
  String? _environmentSupervisorsRegistered;
  String? _environmentSupervisorTarget;
  String? _sanitaryWorkerCount;
  String? _sanitaryWorkersRegistered;
  String? _sanitaryWorkerTarget;
  String? _driverCount;
  String? _driversRegistered;
  String? _driverTarget;
  String? _helperCount;
  String? _helpersRegistered;
  String? _helperTarget;
  List<Attendance>? _attendance;
UlbDetailsModel copyWith({  String? ulbId,
  String? ulbName,
  String? ulbTypeId,
  String? ulbTypeName,
  String? score,
  String? totalWards,
  String? wardsRegistered,
  String? wardTarget,
  String? wardsCovered,
  String? wardsNotCovered,
  String? vehiclesReachedWard,
  String? vehiclesNotReachedWard,
  String? routeCoveragePct,
  String? totalAssignedRouteKm,
  String? totalMatchedRouteKm,
  String? uncoveredRouteKm,
  String? d2dVehiclesRegistered,
  String? d2dVehicleTarget,
  String? totalVehicles,
  String? totalVehicleTarget,
  String? activeVehicles,
  String? notReporting,
  String? vehiclesNeverSentData,
  String? totalEmployee,
  String? totalEmployees,
  String? sanitaryInspectorCount,
  String? sanitaryInspectorsRegistered,
  String? sanitaryInspectorTarget,
  String? environmentSupervisorCount,
  String? environmentSupervisorsRegistered,
  String? environmentSupervisorTarget,
  String? sanitaryWorkerCount,
  String? sanitaryWorkersRegistered,
  String? sanitaryWorkerTarget,
  String? driverCount,
  String? driversRegistered,
  String? driverTarget,
  String? helperCount,
  String? helpersRegistered,
  String? helperTarget,
  List<Attendance>? attendance,
}) => UlbDetailsModel(  ulbId: ulbId ?? _ulbId,
  ulbName: ulbName ?? _ulbName,
  ulbTypeId: ulbTypeId ?? _ulbTypeId,
  ulbTypeName: ulbTypeName ?? _ulbTypeName,
  score: score ?? _score,
  totalWards: totalWards ?? _totalWards,
  wardsRegistered: wardsRegistered ?? _wardsRegistered,
  wardTarget: wardTarget ?? _wardTarget,
  wardsCovered: wardsCovered ?? _wardsCovered,
  wardsNotCovered: wardsNotCovered ?? _wardsNotCovered,
  vehiclesReachedWard: vehiclesReachedWard ?? _vehiclesReachedWard,
  vehiclesNotReachedWard: vehiclesNotReachedWard ?? _vehiclesNotReachedWard,
  routeCoveragePct: routeCoveragePct ?? _routeCoveragePct,
  totalAssignedRouteKm: totalAssignedRouteKm ?? _totalAssignedRouteKm,
  totalMatchedRouteKm: totalMatchedRouteKm ?? _totalMatchedRouteKm,
  uncoveredRouteKm: uncoveredRouteKm ?? _uncoveredRouteKm,
  d2dVehiclesRegistered: d2dVehiclesRegistered ?? _d2dVehiclesRegistered,
  d2dVehicleTarget: d2dVehicleTarget ?? _d2dVehicleTarget,
  totalVehicles: totalVehicles ?? _totalVehicles,
  totalVehicleTarget: totalVehicleTarget ?? _totalVehicleTarget,
  activeVehicles: activeVehicles ?? _activeVehicles,
  notReporting: notReporting ?? _notReporting,
  vehiclesNeverSentData: vehiclesNeverSentData ?? _vehiclesNeverSentData,
  totalEmployee: totalEmployee ?? _totalEmployee,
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
  String? get ulbId => _ulbId;
  String? get ulbName => _ulbName;
  String? get ulbTypeId => _ulbTypeId;
  String? get ulbTypeName => _ulbTypeName;
  String? get score => _score;
  String? get totalWards => _totalWards;
  String? get wardsRegistered => _wardsRegistered;
  String? get wardTarget => _wardTarget;
  String? get wardsCovered => _wardsCovered;
  String? get wardsNotCovered => _wardsNotCovered;
  String? get vehiclesReachedWard => _vehiclesReachedWard;
  String? get vehiclesNotReachedWard => _vehiclesNotReachedWard;
  String? get routeCoveragePct => _routeCoveragePct;
  String? get totalAssignedRouteKm => _totalAssignedRouteKm;
  String? get totalMatchedRouteKm => _totalMatchedRouteKm;
  String? get uncoveredRouteKm => _uncoveredRouteKm;
  String? get d2dVehiclesRegistered => _d2dVehiclesRegistered;
  String? get d2dVehicleTarget => _d2dVehicleTarget;
  String? get totalVehicles => _totalVehicles;
  String? get totalVehicleTarget => _totalVehicleTarget;
  String? get activeVehicles => _activeVehicles;
  String? get notReporting => _notReporting;
  String? get vehiclesNeverSentData => _vehiclesNeverSentData;
  String? get totalEmployee => _totalEmployee;
  String? get totalEmployees => _totalEmployees;
  String? get sanitaryInspectorCount => _sanitaryInspectorCount;
  String? get sanitaryInspectorsRegistered => _sanitaryInspectorsRegistered;
  String? get sanitaryInspectorTarget => _sanitaryInspectorTarget;
  String? get environmentSupervisorCount => _environmentSupervisorCount;
  String? get environmentSupervisorsRegistered => _environmentSupervisorsRegistered;
  String? get environmentSupervisorTarget => _environmentSupervisorTarget;
  String? get sanitaryWorkerCount => _sanitaryWorkerCount;
  String? get sanitaryWorkersRegistered => _sanitaryWorkersRegistered;
  String? get sanitaryWorkerTarget => _sanitaryWorkerTarget;
  String? get driverCount => _driverCount;
  String? get driversRegistered => _driversRegistered;
  String? get driverTarget => _driverTarget;
  String? get helperCount => _helperCount;
  String? get helpersRegistered => _helpersRegistered;
  String? get helperTarget => _helperTarget;
  List<Attendance>? get attendance => _attendance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ulb_id'] = _ulbId;
    map['ulb_name'] = _ulbName;
    map['ulb_type_id'] = _ulbTypeId;
    map['ulb_type_name'] = _ulbTypeName;
    map['score'] = _score;
    map['total_wards'] = _totalWards;
    map['wards_registered'] = _wardsRegistered;
    map['ward_target'] = _wardTarget;
    map['wards_covered'] = _wardsCovered;
    map['wards_not_covered'] = _wardsNotCovered;
    map['vehicles_reached_ward'] = _vehiclesReachedWard;
    map['vehicles_not_reached_ward'] = _vehiclesNotReachedWard;
    map['route_coverage_pct'] = _routeCoveragePct;
    map['total_assigned_route_km'] = _totalAssignedRouteKm;
    map['total_matched_route_km'] = _totalMatchedRouteKm;
    map['uncovered_route_km'] = _uncoveredRouteKm;
    map['d2d_vehicles_registered'] = _d2dVehiclesRegistered;
    map['d2d_vehicle_target'] = _d2dVehicleTarget;
    map['total_vehicles'] = _totalVehicles;
    map['total_vehicle_target'] = _totalVehicleTarget;
    map['active_vehicles'] = _activeVehicles;
    map['not_reporting'] = _notReporting;
    map['vehicles_never_sent_data'] = _vehiclesNeverSentData;
    map['total_employee'] = _totalEmployee;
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