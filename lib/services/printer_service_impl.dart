import 'package:double_printer/services/printer_service.dart';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_printer/flutter_bluetooth_printer.dart'
    hide CapabilityProfile, Generator, PaperSize;

class PrinterServiceImpl extends PrinterService {
  final List<BluetoothDevice> _devices = [];

  List<BluetoothDevice> get devices => _devices;

  @override
  Future<Uint8List> buildDummyData(String title) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);

    List<int> bytes = [];

    bytes += generator.text(
      'Struk Pembelian $title',
      styles: PosStyles(align: PosAlign.center, bold: true),
      linesAfter: 1,
    );

    bytes += generator.hr(); // garis pemisah

    bytes += generator.text(
      'CINO CINO CINO CINO CINO CINO CINO CINO CINO CINO CINO CINO',
    );

    bytes += generator.hr();

    bytes += generator.text(
      'Total  : Rp 30.000',
      styles: PosStyles(bold: true),
    );

    bytes += generator.feed(2); // spasi 2 baris
    bytes += generator.cut(); // potong kertas

    return Uint8List.fromList(bytes);
  }

  @override
  Future<void> doublePrinter() async {
    if (_devices.isNotEmpty) {
      for (var device in _devices) {
        final data = await buildDummyData(device.name ?? "Thermal Printer");
        await FlutterBluetoothPrinter.printBytes(
          address: device.address,
          data: data,
          keepConnected: true,
        );
      }
    }
  }

  @override
  Future<void> setupThermalPrinter(BuildContext context) async {
    BluetoothDevice? device = await FlutterBluetoothPrinter.selectDevice(
      context,
    );
    if (device == null) return;
    await FlutterBluetoothPrinter.connect(device.address);
    _devices.add(device);
    if (kDebugMode) {
      debugPrint('log_printer: printer ${device.name} terhubung');
    }
  }
}


  // late ReceiptController _receiptController1;
  // late ReceiptController _receiptController2;

  // BluetoothDevice? _printer1;
  // BluetoothDevice? _printer2;

  // /// Scan printer Bluetooth
  // Future<BluetoothDevice?> scanPrinters(BuildContext context) async {
  //   return await FlutterBluetoothPrinter.selectDevice(context);
  // }

  // Future setDevices1(BluetoothDevice _devices) async {
  //   await FlutterBluetoothPrinter.connect(_devices.address);
  //   _printer1 = _devices;
  //   if (_printer1 != null && kDebugMode) {
  //     debugPrint("log: berhasil terhubung ke printer 1");
  //     final data = await buildData("1");
  //     await FlutterBluetoothPrinter.printBytes(
  //       address: _printer1!.address,
  //       data: data,
  //       keepConnected: true,
  //     );
  //   }
  // }

  // Future setDevices2(BluetoothDevice _devices) async {
  //   await FlutterBluetoothPrinter.connect(_devices.address);
  //   _printer2 = _devices;
  //   if (_printer2 != null && kDebugMode) {
  //     debugPrint("log: berhasil terhubung ke printer 2");
  //     final data = await buildData("2");
  //     await FlutterBluetoothPrinter.printBytes(
  //       address: _printer2!.address,
  //       data: data,
  //       keepConnected: true,
  //     );
  //   }
  // }

  // Future doublePrinter() async {
  //   final dapur = await buildData("SELAMAT PAGI CINO");
  //   await FlutterBluetoothPrinter.printBytes(
  //     address: _printer1!.address,
  //     data: dapur,
  //     keepConnected: true,
  //   );

  //   final kasir = await buildData("SEMOGA KAMU SUKA YAA LUVVV");
  //   await FlutterBluetoothPrinter.printBytes(
  //     address: _printer2!.address,
  //     data: kasir,
  //     keepConnected: true,
  //   );
  // }

  // /// Print ke printer 1
  // Future<void> printToPrinter1(String text) async {
  //   if (_printer1 == null) throw Exception("Printer 1 belum dipilih");
  //   await _receiptController1.print(address: _printer1!.address);
  // }

  // /// Print ke printer 2
  // Future<void> printToPrinter2(String text) async {
  //   if (_printer2 == null) throw Exception("Printer 2 belum dipilih");
  //   await _receiptController2.print(address: _printer2!.address);
  // }

  // Future<Uint8List> buildData(String id) async {
  //   final profile = await CapabilityProfile.load();
  //   final generator = Generator(PaperSize.mm58, profile);

  //   List<int> bytes = [];

  //   bytes += generator.text(
  //     'Struk Pembelian $id',
  //     styles: PosStyles(align: PosAlign.center, bold: true),
  //     linesAfter: 1,
  //   );

  //   bytes += generator.hr(); // garis pemisah

  //   for (var i = 0; i < 10; i++) {
  //     bytes += generator.text(
  //       'CINO CINO CINO CINO CINO CINO CINO CINO CINO CINO CINO CINO',
  //     );
  //   }
  //   bytes += generator.hr();

  //   bytes += generator.text(
  //     'Total  : Rp 30.000',
  //     styles: PosStyles(bold: true),
  //   );

  //   bytes += generator.feed(2); // spasi 2 baris
  //   bytes += generator.cut(); // potong kertas

  //   return Uint8List.fromList(bytes);
  // }