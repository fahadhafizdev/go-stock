class AuditLogModel {
  final int id;
  final String action;
  final String entityType;
  final int? entityId;
  final String? actorName;
  final String? createdAt;

  const AuditLogModel({
    required this.id,
    required this.action,
    required this.entityType,
    this.entityId,
    this.actorName,
    this.createdAt,
  });

  factory AuditLogModel.fromJson(Map<String, dynamic> json) {
    final actor = json['actor'] as Map<String, dynamic>?;
    return AuditLogModel(
      id: json['id'] as int,
      action: json['action'] as String,
      entityType: json['entity_type'] as String,
      entityId: json['entity_id'] as int?,
      actorName: actor?['name'] as String?,
      createdAt: json['created_at'] as String?,
    );
  }
}
