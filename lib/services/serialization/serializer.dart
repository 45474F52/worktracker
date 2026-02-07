import 'dart:collection';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:work_tracker/services/serialization/i_type_serializer.dart';
import 'package:work_tracker/utils/type_extensions.dart';

abstract class Serializer {
  static const String folderName = 'wt_data';
  static const String fileExtension = '.wtd';

  static final HashMap<Type, ITypeSerializer> _registry = HashMap();

  static bool register<T extends Object>(ITypeSerializer<T> serializer) {
    if (_registry.containsKey((T))) {
      return false;
    }
    _registry[T] = serializer;
    return true;
  }

  static Future<void> serialize<T extends Object>(T item) async {
    final file = await _getFile(T.formatString());
    final serializer = _registry[T];

    if (serializer == null) {
      throw StateError('No serializer for $T');
    }

    final data = serializer.serialize(item);
    await file.writeAsString(data);
  }

  static Future<T?> deserialize<T extends Object>() async {
    final serializer = _registry[T];

    if (serializer == null) {
      throw StateError('No serializer for $T');
    }

    final file = await _getFile(T.formatString());
    String data = await file.readAsString();

    if (data.isEmpty) {
      return null;
    }

    return serializer.deserialize(data);
  }

  static Future<File> _getFile(String fileName) async {
    String path = p.join(folderName, fileName + fileExtension);

    final file = File(path);

    if (!await file.exists()) {
      await file.create(recursive: true);
    }

    return file;
  }
}
