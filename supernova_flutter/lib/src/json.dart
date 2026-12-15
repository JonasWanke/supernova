import 'package:flutter/rendering.dart';
import 'package:supernova/supernova.dart';

class EdgeInsetsJsonConverter implements JsonConverter<EdgeInsets, JsonObject> {
  const EdgeInsetsJsonConverter();

  @override
  EdgeInsets fromJson(JsonObject json) {
    return EdgeInsets.fromLTRB(
      json['left'] as double,
      json['top'] as double,
      json['right'] as double,
      json['bottom'] as double,
    );
  }

  @override
  JsonObject toJson(EdgeInsets object) {
    return {
      'left': object.left,
      'top': object.top,
      'right': object.right,
      'bottom': object.bottom,
    };
  }
}
