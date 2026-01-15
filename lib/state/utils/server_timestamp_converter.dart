import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

class ServerTimestampConverter implements JsonConverter<DateTime, Object> {
  const ServerTimestampConverter();

  @override
  DateTime fromJson(Object json) {
    if (json is Timestamp) {
      return json.toDate();
    } else if (json is String) {
    return DateTime.parse(json);
  } else {
      return DateTime.fromMillisecondsSinceEpoch(0);
    }
  }

  @override
  Object toJson(DateTime date) {
    return Timestamp.fromDate(date);
  }
}