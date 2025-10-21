import 'package:intl/intl.dart';

class EndPoints{
  static const String radioEndpoint='/api/v3/radios';
  static const String recitersEndpoint= "/api/v3/reciters";
  static String get timeEndpoint {
    final date = DateFormat('dd-MM-yyyy').format(DateTime.now());
    return '/v1/timingsByCity/$date';
  }
}