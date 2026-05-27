import 'dart:async';
import 'package:flutter/material.dart';

class DayData {
  final String day;
  final double energy;
  final int water;

  DayData({required this.day, required this.energy, required this.water});
}

class CustomFlow {
  final String name;
  final String desc;
  bool active;

  CustomFlow({required this.name, required this.desc, this.active = true});
}

class AppState extends ChangeNotifier {
  // Navigation active tab
  int _currentTabIndex = 0;
  int get currentTabIndex => _currentTabIndex;

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  // Dashboard Appliance States
  bool _hvacActive = true;
  bool get hvacActive => _hvacActive;

  bool _evActive = true;
  bool get evActive => _evActive;

  bool _sprinklerActive = false;
  bool get sprinklerActive => _sprinklerActive;

  bool _isScheduled = false;
  bool get isScheduled => _isScheduled;

  bool _showNotification = false;
  bool get showNotification => _showNotification;

  String _notificationMessage = "";
  String get notificationMessage => _notificationMessage;

  Timer? _notificationTimer;

  void setHvacActive(bool active) {
    _hvacActive = active;
    notifyListeners();
  }

  void setEvActive(bool active) {
    _evActive = active;
    notifyListeners();
  }

  void setSprinklerActive(bool active) {
    _sprinklerActive = active;
    notifyListeners();
  }

  void activateAll() {
    _hvacActive = true;
    _evActive = true;
    _sprinklerActive = true;
    notifyListeners();
  }

  void toggleSchedule() {
    _isScheduled = !_isScheduled;
    _notificationMessage = _isScheduled
        ? "EV charging successfully scheduled!"
        : "EV schedule cancelled.";
    _showNotification = true;
    notifyListeners();

    _notificationTimer?.cancel();
    _notificationTimer = Timer(const Duration(seconds: 3), () {
      _showNotification = false;
      notifyListeners();
    });
  }

  // Dynamic calculations for Dashboard
  double get hvacDraw => _hvacActive ? 1.2 : 0.0;
  double get evDraw => _evActive ? 7.4 : 0.0;
  double get sprinklerDraw => _sprinklerActive ? 18.0 : 0.0;

  double get totalPower => double.parse((hvacDraw + evDraw).toStringAsFixed(1));
  String get waterFlow => _sprinklerActive ? "18 L/m" : "0 L/m";
  int get waterToday => _sprinklerActive ? 258 : 240;

  // Usage Screen States
  int _activeDayIndex = 3; // THU
  int get activeDayIndex => _activeDayIndex;

  bool _isAutomated = false;
  bool get isAutomated => _isAutomated;

  bool _savingsToast = false;
  bool get savingsToast => _savingsToast;

  String _savingsToastMessage = "";
  String get savingsToastMessage => _savingsToastMessage;

  Timer? _savingsTimer;

  final List<DayData> weeklyData = [
    DayData(day: "MON", energy: 12.5, water: 380),
    DayData(day: "TUE", energy: 15.8, water: 410),
    DayData(day: "WED", energy: 19.4, water: 490),
    DayData(day: "THU", energy: 22.1, water: 240),
    DayData(day: "FRI", energy: 11.2, water: 310),
    DayData(day: "SAT", energy: 9.8, water: 290),
    DayData(day: "SUN", energy: 14.2, water: 350),
  ];

  DayData get activeDayData => weeklyData[_activeDayIndex];

  void setActiveDayIndex(int index) {
    _activeDayIndex = index;
    notifyListeners();
  }

  void toggleAutomation() {
    _isAutomated = !_isAutomated;
    if (_isAutomated) {
      _savingsToastMessage = "Automation saved! Shifting dishwasher off-peak.";
      _savingsToast = true;
      notifyListeners();

      _savingsTimer?.cancel();
      _savingsTimer = Timer(const Duration(seconds: 3), () {
        _savingsToast = false;
        notifyListeners();
      });
    } else {
      notifyListeners();
    }
  }

  // Automations Screen States
  bool _ecoMode = true;
  bool get ecoMode => _ecoMode;

  bool _sprinklerFlow = true;
  bool get sprinklerFlow => _sprinklerFlow;

  bool _evScheduled = true;
  bool get evScheduled => _evScheduled;

  final List<CustomFlow> _customFlows = [];
  List<CustomFlow> get customFlows => _customFlows;

  void setEcoMode(bool active) {
    _ecoMode = active;
    notifyListeners();
  }

  void setSprinklerFlow(bool active) {
    _sprinklerFlow = active;
    notifyListeners();
  }

  void setEvScheduled(bool active) {
    _evScheduled = active;
    notifyListeners();
  }

  void addCustomFlow(String name, String desc) {
    _customFlows.add(CustomFlow(name: name, desc: desc, active: true));
    notifyListeners();
  }

  void toggleCustomFlow(int index, bool active) {
    _customFlows[index].active = active;
    notifyListeners();
  }

  // Dynamic calculations for Automations
  int get activeFlowsCount {
    int count = 0;
    if (_ecoMode) count++;
    if (_sprinklerFlow) count++;
    if (_evScheduled) count++;
    count += _customFlows.where((f) => f.active).length;
    return count;
  }

  double get totalSavings {
    double savings = 0.50; // base savings
    if (_ecoMode) savings += 1.50;
    if (_sprinklerFlow) savings += 0.70;
    if (_evScheduled) savings += 2.00;
    savings += _customFlows.where((f) => f.active).length * 0.50;
    return double.parse(savings.toStringAsFixed(2));
  }

  double get totalOffset {
    double offset = 2.0; // base offset
    if (_ecoMode) offset += 4.5;
    if (_sprinklerFlow) offset += 1.2;
    if (_evScheduled) offset += 4.7;
    offset += _customFlows.where((f) => f.active).length * 1.0;
    return double.parse(offset.toStringAsFixed(1));
  }

  int get efficiencyScore {
    int score = 70;
    if (_ecoMode) score += 10;
    if (_sprinklerFlow) score += 5;
    if (_evScheduled) score += 9;
    score += _customFlows.where((f) => f.active).length * 2;
    return score;
  }

  @override
  void dispose() {
    _notificationTimer?.cancel();
    _savingsTimer?.cancel();
    super.dispose();
  }
}
