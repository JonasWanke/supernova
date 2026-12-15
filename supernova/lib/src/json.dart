import 'id.dart';
import 'string.dart';

/// Any decoded JSON value: `null`, [bool], [num], [String], [JsonArray], or
/// [JsonObject].
typedef Json = dynamic;
typedef JsonObject = Map<String, dynamic>;
typedef JsonArray = List<dynamic>;

typedef FromJson<T> = T Function(Json json);
typedef FromJsonMap<T extends Object> = T Function(JsonObject json);
typedef FromNullableJsonMap<T extends Object> = T? Function(JsonObject? it);
typedef FromJsonList<T extends Object> = T Function(JsonArray json);
typedef FromNullableJsonList<T extends Object> = T? Function(JsonArray? it);

abstract interface class ToJson {
  Json toJson();
}

abstract interface class ToJsonString implements ToJson {
  @override
  String toJson();
}

abstract interface class ToJsonMap implements ToJson {
  @override
  JsonObject toJson();
}

// Iterable
extension ToJsonIterableToJsonSupernova<T extends ToJson> on Iterable<T> {
  JsonArray toJson() => map((it) => it.toJson()).toList();
}

extension ToJsonStringIterableToJsonSupernova<T extends ToJsonString>
    on Iterable<T> {
  List<String> toJson() => map((it) => it.toJson()).toList();
}

// Map
extension IdMapToJsonSupernova<T extends ToJson> on IdMap<T> {
  JsonObject toJson() =>
      map((key, value) => MapEntry(key.value, value.toJson()));
}

Map<Id<K>, T> idMapFromJson<K, T extends Object>(
  JsonObject json,
  FromJson<T> fromJson,
) => json.map((key, value) => MapEntry(Id(key), fromJson(value)));

// Enum
mixin EnumJson on Enum {
  static T fromJson<T extends Enum>(List<T> values, String json) =>
      values.byName(json);
  static T? fromJsonOrNull<T extends Enum>(List<T> values, String? json) =>
      json == null ? null : values.byName(json);

  static Set<T> setFromJson<T extends Enum>(List<T> values, JsonArray json) =>
      json.cast<String>().map((it) => fromJson(values, it)).toSet();

  String toJson() => name;
}

extension EnumSetToJsonSupernova<T extends EnumJson> on Set<T> {
  List<String> toJson() => map((it) => it.toJson()).toList();
}

extension FromJsonMapNullableSupernova<T extends Object> on FromJsonMap<T> {
  FromNullableJsonMap<T> get orNull =>
      (it) => it == null ? null : this(it);
}

extension FromJsonListNullableSupernova<T extends Object> on FromJsonList<T> {
  FromNullableJsonList<T> get orNull =>
      (it) => it == null ? null : this(it);
}

// Utils
Json debugShortenJson(Json json) {
  const maxLength = 100;

  if (json is String) {
    return json.limitWithEllipsis(maxLength);
  } else if (json is JsonArray) {
    return json.map<Json>(debugShortenJson).toList();
  } else if (json is JsonObject) {
    return json.map<String, Json>(
      (key, value) => MapEntry<String, Json>(key, debugShortenJson(value)),
    );
  }
  return json;
}
