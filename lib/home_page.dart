import 'package:double_printer/container_injection.dart';
import 'package:double_printer/services/printer_service_impl.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_printer/flutter_bluetooth_printer.dart';
import 'package:get_it/get_it.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final device1 = TextEditingController();
  final device2 = TextEditingController();

  final service = sl<PrinterServiceImpl>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    device1.dispose();
    device2.dispose();
    super.dispose();
  }

  _tapConnected() async {
    await service.setupThermalPrinter(context).then((_) {
      debugPrint("log_printer: sudah bisa ck");
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PRINTER YANG TERSAMBUNG',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: service.devices.length,
                itemBuilder: (context, index) {
                  BluetoothDevice device = service.devices[index];
                  return ListTile(title: Text(device.name ?? 'No name'));
                },
              ),
            ),
            ElevatedButton(
              onPressed: _tapConnected,
              child: Text('connect printer'),
            ),
            ElevatedButton(
              onPressed: () async {
                await service.doublePrinter();
              },
              child: Text('double print'),
            ),
          ],
        ),
      ),
    );
  }

  void showDialogLoading() async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Center(child: CupertinoActivityIndicator()),
        );
      },
    );
  }
}
