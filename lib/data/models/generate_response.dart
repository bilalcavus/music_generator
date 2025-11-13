class GenerateResponse {
  final int code;
  final String msg;
  final GenerateData data;

  GenerateResponse({required this.code, required this.msg, required this.data});

  factory GenerateResponse.fromJson(Map<String, dynamic> json) {
    return GenerateResponse(
      code: json['code'],
      msg: json['msg'],
      data: GenerateData.fromJson(json['data']),
    );
  }
}

class GenerateData {
  final String taskId;

  GenerateData({required this.taskId});

  factory GenerateData.fromJson(Map<String, dynamic> json) {
    return GenerateData(
      taskId: json['taskId'],
    );
  }
}
