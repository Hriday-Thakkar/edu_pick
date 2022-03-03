import 'dart:convert';

Planner plannerFromJson(String str) => Planner.fromJson(json.decode(str));

String plannerToJson(Planner data) => json.encode(data.toJson());

class Planner {
    Planner({
        this.id,
        this.subjectName,
        this.subjectId,
        this.title,
        this.description,
        this.userId,
        this.isCompleted,
        this.createdAt,
    });

    String? id;
    String? subjectName;
    String? subjectId;
    String? title;
    String? description;
    String? userId;
    bool? isCompleted;
    dynamic createdAt;

    factory Planner.fromJson(Map<String, dynamic> json) => Planner(
        id: json["id"],
        subjectName: json["subjectName"],
        subjectId: json["subjectId"],
        title: json["title"],
        description: json["description"],
        userId: json["userId"],
        isCompleted: json["isCompleted"],
        createdAt: json["createdAt"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "subjectName": subjectName,
        "subjectId": subjectId,
        "title": title,
        "description": description,
        "userId": userId,
        "isCompleted": isCompleted,
        "createdAt": createdAt,
    };
}
