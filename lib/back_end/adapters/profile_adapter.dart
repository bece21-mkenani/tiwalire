
import 'package:hive/hive.dart';
import 'package:tiwalire/feature_setting/models/setting_model.dart';
class ProfileAdapter extends TypeAdapter<Profile> {
  @override
  final int typeId = 2; 

  @override
  Profile read(BinaryReader reader) {
    return Profile(
      name: reader.readString(),
      avatarPath: reader.readString(),
      age: reader.readInt(),
      grade: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, Profile obj) {
    writer
      ..writeString(obj.name)
      ..writeString(obj.avatarPath)
      ..writeInt(obj.age)
      ..writeString(obj.grade);
  }
}