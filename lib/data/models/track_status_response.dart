class TrackStatusResponse {
  const TrackStatusResponse({
    required this.code,
    required this.msg,
    required this.data,
  });

  final int code;
  final String msg;
  final StatusData data;

  factory TrackStatusResponse.fromJson(Map<String, dynamic> json) {
    return TrackStatusResponse(
      code: json['code'],
      msg: json['msg'],
      data: StatusData.fromJson(json['data']),
    );
  }

    TrackStatusResponse copyWith({
    int? code,
    String? msg,
    StatusData? data,
  }) {
    return TrackStatusResponse(
      code: code ?? this.code,
      msg: msg ?? this.msg,
      data: data ?? this.data,
    );
  }
}

class StatusData {
  const StatusData({
    required this.taskId,
    required this.status,
    this.response,
  });

  final String taskId;
  final String status;
  final StatusResponse? response;

  factory StatusData.fromJson(Map<String, dynamic> json) {
    return StatusData(
      taskId: json['taskId'],
      status: json['status'],
      response: json['response'] != null 
          ? StatusResponse.fromJson(json['response'])
          : null,
    );
  }

  StatusData copyWith({
    final String? taskId,
    final String? status,
    final StatusResponse? response,
  }) {
    return StatusData(
      taskId: taskId ?? this.taskId,
      status: status ?? this.status,
      response: response ?? this.response,
    );
  }
  
}

class StatusResponse {
  const StatusResponse({required this.data});

  final List<AudioData> data;

  factory StatusResponse.fromJson(Map<String, dynamic> json) {
    // API uses 'sunoData' not 'data'
    final dataList = json['sunoData'] ?? json['data'];
    return StatusResponse(
      data: dataList != null
          ? (dataList as List)
              .map((item) => AudioData.fromJson(item))
              .toList()
          : [],
    );
  }
}

class AudioData {
  const AudioData({
    required this.id,
    required this.audioUrl,
    required this.title,
    required this.tags,
    this.duration,
    this.imageUrl,
    this.streamAudioUrl,
  });

  final String id;
  final String audioUrl;
  final String title;
  final String tags;
  final double? duration;
  final String? imageUrl;
  final String? streamAudioUrl;

  factory AudioData.fromJson(Map<String, dynamic> json) {
    return AudioData(
      id: json['id'] ?? '',
      audioUrl: json['audioUrl'] ?? json['audio_url'] ?? '',
      title: json['title'] ?? 'Untitled',
      tags: json['tags'] ?? '',
      duration: json['duration'] != null ? (json['duration'] as num).toDouble() : null,
      imageUrl: json['imageUrl'],
      streamAudioUrl: json['streamAudioUrl'],
    );
  }

  AudioData copyWith({
    final String? id,
    final String? audioUrl,
    final String? title,
    final String? tags,
    final double? duration,
    final String? imageUrl,
    final String? streamAudioUrl,
  }) {
    return AudioData(
      id: id ?? this.id,
      audioUrl: audioUrl ?? this.audioUrl,
      title: title ?? this.title,
      tags: tags ?? this.tags,
      duration: duration ?? this.duration,
      imageUrl: imageUrl ?? this.imageUrl,
      streamAudioUrl: streamAudioUrl ?? this.streamAudioUrl,
    );
  }
}
