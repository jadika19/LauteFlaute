class Recording {
  final String id;
  final String classId;
  final DateTime recordStartTime;
  final Duration? redTime;
  final Duration? yellowTime;
  final Duration? greenTime;
  final double decibelLevel;

  const Recording({
    required this.id,
    required this.classId,
    required this.recordStartTime,
    required this.redTime,
    required this.yellowTime,
    required this.greenTime,
    required this.decibelLevel,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'classId': classId,
      'recordStartTime': recordStartTime.toIso8601String(),
      'redTime': redTime?.inSeconds ?? 0,
      'yellowTime': yellowTime?.inSeconds ?? 0,
      'greenTime': greenTime?.inSeconds ?? 0,
      'decibelLevel': decibelLevel,
    };
  }

  factory Recording.fromMap(Map<String, dynamic> map) {
    return Recording(
      id: map['id'],
      classId: map['classId'],
      recordStartTime: DateTime.parse(map['recordStartTime']),
      redTime: Duration(seconds: map['redTime']),
      yellowTime: Duration(seconds: map['yellowTime']),
      greenTime: Duration(seconds: map['greenTime']),
      decibelLevel: map['decibelLevel'],
    );
  }

  @override
  String toString() {
    return 'Recording{id: $id, classId: $classId, recordStartTime: $recordStartTime, redTime: $redTime, yellowTime: $yellowTime, greenTime: $greenTime, decibelLevel: $decibelLevel}';
  }
}
