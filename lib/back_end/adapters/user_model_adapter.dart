import 'package:hive/hive.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';

class UserModelAdapter extends TypeAdapter<UserModel> {

  @override
  final int typeId = 1;
  
  @override
  UserModel read(BinaryReader reader) {
    final id = reader.readString();
    final name = reader.readString();
    final avatarPath = reader.readString();
    final age = reader.readInt();
    final grade = reader.readString();

    return UserModel(
      id: id,
      name: name,
      avatarPath: avatarPath,
      age: age,
      grade: grade,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.avatarPath);
    writer.writeInt(obj.age);
    writer.writeString(obj.grade);
  }
}
