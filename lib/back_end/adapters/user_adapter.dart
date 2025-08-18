// user_adapter.dart
import 'package:hive/hive.dart';
import 'package:tiwalire/back_end/models/user_model.dart';

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0; // Must match @HiveType(typeId: 0) in your model

  @override
  User read(BinaryReader reader) {
    final fields = reader.readByte();
    return User(
      id: reader.readString(),
      name: reader.readString(),
      profilePicturePath: fields > 2 ? reader.readString() : null,
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(3) // Number of fields
      ..writeString(obj.id)
      ..writeString(obj.name)
      ..writeString(obj.profilePicturePath ?? '');
  }
}