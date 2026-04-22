import 'dart:convert';

AuthModel authModelFromJson(String str) => AuthModel.fromJson(json.decode(str));

String authModelToJson(AuthModel data) => json.encode(data.toJson());

class AuthModel {
  final String? message;
  final Data? data;
  final int? status;

  AuthModel({this.message, this.data, this.status});

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {"message": message, "data": data?.toJson(), "status": status};
}

class Data {
  final dynamic scope;
  final String? userUuid;
  final int? userId;
  final int? roleId;
  final String? uuid;
  final String? name;
  final String? message;
  final int? status;
  final dynamic entityUuid;
  final int? entityId;
  final String? entityType;
  final String? email;
  final String? contactNumber;
  final dynamic profileImage;
  final String? roleUuid;
  final String? roleName;
  final bool? canChangePassword;
  final bool? emailVerified;
  final bool? contactVerified;
  final dynamic canViewTrip;
  final String? accessToken;
  final String? tokenType;
  final int? expiresIn;

  Data({
    this.scope,
    this.userUuid,
    this.userId,
    this.roleId,
    this.uuid,
    this.name,
    this.message,
    this.status,
    this.entityUuid,
    this.entityId,
    this.entityType,
    this.email,
    this.contactNumber,
    this.profileImage,
    this.roleUuid,
    this.roleName,
    this.canChangePassword,
    this.emailVerified,
    this.contactVerified,
    this.canViewTrip,
    this.accessToken,
    this.tokenType,
    this.expiresIn,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    scope: json["scope"],
    userUuid: json["userUuid"],
    userId: json["userId"],
    roleId: json["roleId"],
    uuid: json["uuid"],
    name: json["name"],
    message: json["message"],
    status: json["status"],
    entityUuid: json["entityUuid"],
    entityId: json["entityId"],
    entityType: json["entityType"],
    email: json["email"],
    contactNumber: json["contactNumber"],
    profileImage: json["profileImage"],
    roleUuid: json["roleUuid"],
    roleName: json["roleName"],
    canChangePassword: json["canChangePassword"],
    emailVerified: json["emailVerified"],
    contactVerified: json["contactVerified"],
    canViewTrip: json["canViewTrip"],
    accessToken: json["access_token"],
    tokenType: json["token_type"],
    expiresIn: json["expires_in"],
  );

  Map<String, dynamic> toJson() => {
    "scope": scope,
    "userUuid": userUuid,
    "userId": userId,
    "roleId": roleId,
    "uuid": uuid,
    "name": name,
    "message": message,
    "status": status,
    "entityUuid": entityUuid,
    "entityId": entityId,
    "entityType": entityType,
    "email": email,
    "contactNumber": contactNumber,
    "profileImage": profileImage,
    "roleUuid": roleUuid,
    "roleName": roleName,
    "canChangePassword": canChangePassword,
    "emailVerified": emailVerified,
    "contactVerified": contactVerified,
    "canViewTrip": canViewTrip,
    "access_token": accessToken,
    "token_type": tokenType,
    "expires_in": expiresIn,
  };
}