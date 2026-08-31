// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Articles_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ArticlesResponseAdapter extends TypeAdapter<ArticlesResponse> {
  @override
  final typeId = 2;

  @override
  ArticlesResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ArticlesResponse(
      status: fields[0] as String?,
      totalResults: fields[1] as num?,
      code: fields[2] as String?,
      message: fields[3] as String?,
      articles: (fields[4] as List?)?.cast<Article>(),
    );
  }

  @override
  void write(BinaryWriter writer, ArticlesResponse obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.status)
      ..writeByte(1)
      ..write(obj.totalResults)
      ..writeByte(2)
      ..write(obj.code)
      ..writeByte(3)
      ..write(obj.message)
      ..writeByte(4)
      ..write(obj.articles);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ArticlesResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
