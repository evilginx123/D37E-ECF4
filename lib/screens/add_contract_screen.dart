import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contract.dart';
import '../providers/contract_provider.dart';

class AddContractScreen extends StatefulWidget {
  const AddContractScreen({super.key});

  @override
  State<AddContractScreen> createState() => _AddContractScreenState();
}

class _AddContractScreenState extends State<AddContractScreen> {
  final _formKey = GlobalKey<FormState>();

  final _husbandNameController = TextEditingController();
  final _husbandRepresentativeController = TextEditingController();
  final _wifeNameController = TextEditingController();
  final _wifeGuardianController = TextEditingController();
  final _civilContractNumberController = TextEditingController();
  final _contractPlaceController = TextEditingController();
  final _dowryController = TextEditingController();
  final _witness1Controller = TextEditingController();
  final _witness2Controller = TextEditingController();
  DateTime? _religiousContractDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة عقد زواج'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _husbandNameController,
                  decoration: const InputDecoration(labelText: 'اسم الزوج'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال اسم الزوج';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _husbandRepresentativeController,
                  decoration: const InputDecoration(labelText: 'وكيل الزوج'),
                ),
                TextFormField(
                  controller: _wifeNameController,
                  decoration: const InputDecoration(labelText: 'اسم الزوجة'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال اسم الزوجة';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _wifeGuardianController,
                  decoration: const InputDecoration(labelText: 'ولي أمر الزوجة'),
                ),
                TextFormField(
                  controller: _civilContractNumberController,
                  decoration: const InputDecoration(labelText: 'رقم العقد المدني'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        _religiousContractDate = pickedDate;
                      });
                    }
                  },
                  child: Text(
                    _religiousContractDate == null
                        ? 'اختر تاريخ العقد الشرعي'
                        : 'تاريخ العقد الشرعي: ${_religiousContractDate!.toLocal()}'.split(' ')[0],
                  ),
                ),
                TextFormField(
                  controller: _contractPlaceController,
                  decoration: const InputDecoration(labelText: 'مكان العقد'),
                ),
                TextFormField(
                  controller: _dowryController,
                  decoration: const InputDecoration(labelText: 'الصداق المقدم'),
                ),
                TextFormField(
                  controller: _witness1Controller,
                  decoration: const InputDecoration(labelText: 'الشاهد الأول'),
                ),
                TextFormField(
                  controller: _witness2Controller,
                  decoration: const InputDecoration(labelText: 'الشاهد الثاني'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() && _religiousContractDate != null) {
                      final contract = Contract(
                        husbandName: _husbandNameController.text,
                        husbandRepresentative: _husbandRepresentativeController.text,
                        wifeName: _wifeNameController.text,
                        wifeGuardian: _wifeGuardianController.text,
                        civilContractNumber: _civilContractNumberController.text,
                        religiousContractDate: _religiousContractDate!,
                        contractPlace: _contractPlaceController.text,
                        dowry: _dowryController.text,
                        witness1: _witness1Controller.text,
                        witness2: _witness2Controller.text,
                      );
                      Provider.of<ContractProvider>(context, listen: false).addContract(contract);
                      Navigator.of(context).pop();
                    }
                  },
                  child: const Text('حفظ'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
