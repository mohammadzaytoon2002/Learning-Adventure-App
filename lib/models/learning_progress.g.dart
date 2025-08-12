// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_progress.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LearningProgressAdapter extends TypeAdapter<LearningProgress> {
  @override
  final int typeId = 0;

  @override
  LearningProgress read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LearningProgress(
      moduleId: fields[0] as String,
      moduleName: fields[1] as String,
      completionPercentage: fields[2] as double,
      totalTimeSpent: fields[3] as int,
      lastAccessed: fields[4] as DateTime,
      completedItems: (fields[5] as List).cast<String>(),
      totalItems: fields[6] as int,
      additionalData: (fields[7] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, LearningProgress obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.moduleId)
      ..writeByte(1)
      ..write(obj.moduleName)
      ..writeByte(2)
      ..write(obj.completionPercentage)
      ..writeByte(3)
      ..write(obj.totalTimeSpent)
      ..writeByte(4)
      ..write(obj.lastAccessed)
      ..writeByte(5)
      ..write(obj.completedItems)
      ..writeByte(6)
      ..write(obj.totalItems)
      ..writeByte(7)
      ..write(obj.additionalData);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LearningProgressAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AlphabetItemAdapter extends TypeAdapter<AlphabetItem> {
  @override
  final int typeId = 1;

  @override
  AlphabetItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AlphabetItem(
      letter: fields[0] as String,
      word: fields[1] as String,
      emoji: fields[2] as String,
      soundPath: fields[3] as String,
      isCompleted: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, AlphabetItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.letter)
      ..writeByte(1)
      ..write(obj.word)
      ..writeByte(2)
      ..write(obj.emoji)
      ..writeByte(3)
      ..write(obj.soundPath)
      ..writeByte(4)
      ..write(obj.isCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlphabetItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NumberItemAdapter extends TypeAdapter<NumberItem> {
  @override
  final int typeId = 2;

  @override
  NumberItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NumberItem(
      number: fields[0] as int,
      word: fields[1] as String,
      visualItems: (fields[2] as List).cast<String>(),
      soundPath: fields[3] as String,
      isCompleted: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, NumberItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.number)
      ..writeByte(1)
      ..write(obj.word)
      ..writeByte(2)
      ..write(obj.visualItems)
      ..writeByte(3)
      ..write(obj.soundPath)
      ..writeByte(4)
      ..write(obj.isCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NumberItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ShapeItemAdapter extends TypeAdapter<ShapeItem> {
  @override
  final int typeId = 3;

  @override
  ShapeItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ShapeItem(
      name: fields[0] as String,
      svgPath: fields[1] as String,
      color: fields[2] as String,
      description: fields[3] as String,
      isCompleted: fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ShapeItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.svgPath)
      ..writeByte(2)
      ..write(obj.color)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.isCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShapeItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UserSettingsAdapter extends TypeAdapter<UserSettings> {
  @override
  final int typeId = 4;

  @override
  UserSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserSettings(
      soundEnabled: fields[0] as bool,
      musicEnabled: fields[1] as bool,
      soundVolume: fields[2] as double,
      selectedLanguage: fields[3] as String,
      parentModeEnabled: fields[4] as bool,
      parentPassword: fields[5] as String,
      lastParentAccess: fields[6] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, UserSettings obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.soundEnabled)
      ..writeByte(1)
      ..write(obj.musicEnabled)
      ..writeByte(2)
      ..write(obj.soundVolume)
      ..writeByte(3)
      ..write(obj.selectedLanguage)
      ..writeByte(4)
      ..write(obj.parentModeEnabled)
      ..writeByte(5)
      ..write(obj.parentPassword)
      ..writeByte(6)
      ..write(obj.lastParentAccess);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}