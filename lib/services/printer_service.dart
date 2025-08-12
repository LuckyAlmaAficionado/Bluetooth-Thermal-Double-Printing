import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

abstract class PrinterService {
  Future<void> doublePrinter();
  Future<Uint8List> buildDummyData(String title);
  Future<void> setupThermalPrinter(BuildContext context);
}
