import 'package:double_printer/services/printer_service_impl.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  // Implement services
  sl.registerLazySingleton<PrinterServiceImpl>(() => PrinterServiceImpl());
}
