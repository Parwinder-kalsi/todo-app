class TodoModel {
  String? message;
  String? fullTask;
  String? dateTime;
  bool isComplete = false;

  TodoModel({
    this.message,
    this.fullTask,
    this.dateTime,
    required this.isComplete,
  });

  TodoModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    fullTask = json["fullTask"];
    dateTime = json['dateTime'];
    isComplete = json['isComplete'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['message'] = message!;
    data['fullTask'] = fullTask;
    data['dateTime'] = dateTime;
    data['isComplete'] = isComplete;
    return data;
  }
}
