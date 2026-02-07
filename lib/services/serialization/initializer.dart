import 'package:work_tracker/models/work_stat.dart';
import 'package:work_tracker/services/serialization/serializer.dart';

abstract class Initializer {
  static void initSerializer() {
    Serializer.register(WorkStat.serializer);
  }
}
