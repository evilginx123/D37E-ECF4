import 'package:flutter/material.dart';
import '../models/contract.dart';

class ContractProvider with ChangeNotifier {
  final List<Contract> _contracts = [];

  List<Contract> get contracts => _contracts;

  void addContract(Contract contract) {
    _contracts.add(contract);
    notifyListeners();
  }
}
