import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contract_provider.dart';
import '../screens/add_contract_screen.dart';
import 'package:intl/intl.dart';

class ContractListScreen extends StatelessWidget {
  const ContractListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('عقود الزواج'),
      ),
      body: Consumer<ContractProvider>(
        builder: (context, contractProvider, child) {
          return ListView.builder(
            itemCount: contractProvider.contracts.length,
            itemBuilder: (context, index) {
              final contract = contractProvider.contracts[index];
              return ListTile(
                title: Text('عقد زواج بتاريخ: ${DateFormat('yyyy-MM-dd').format(contract.religiousContractDate)}'),
                subtitle: Text('الزوج: ${contract.husbandName} | الزوجة: ${contract.wifeName}'),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddContractScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
