// app_data_adapter.dart
import 'package:hive/hive.dart';
import 'package:tiwalire/back_end/models/app_model.dart';

class AppDataAdapter extends TypeAdapter<AppData> {
  @override
  final int typeId = 1; // Must match @HiveType(typeId: 1) in your model

  @override
  AppData read(BinaryReader reader) {
    final fields = reader.readByte();
    return AppData()
      ..currentUserId = fields > 0 ? reader.readString() : null
      ..dailyTarget = fields > 1 ? reader.readInt() : 6
      ..completedToday = fields > 2 ? reader.readInt() : 0
      ..progress = fields > 3 ? reader.readDouble() : 0.0;
  }

  @override
  void write(BinaryWriter writer, AppData obj) {
    writer
      ..writeByte(4) // Number of fields
      ..writeString(obj.currentUserId ?? '')
      ..writeInt(obj.dailyTarget)
      ..writeInt(obj.completedToday)
      ..writeDouble(obj.progress);
  }
}