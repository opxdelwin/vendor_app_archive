// AdminData class for audit fields
class AdminData {
  String? createdBy;
  DateTime? createdAt;
  String? lastModifiedBy;
  DateTime? lastModifiedAt;

  AdminData({
    this.createdBy,
    this.createdAt,
    this.lastModifiedBy,
    this.lastModifiedAt,
  });

  factory AdminData.fromJson(Map<String, dynamic> json) => AdminData(
        createdBy: json['created_by'] ?? json['createdBy'],
        createdAt: json['created_at'] != null
            ? DateTime.tryParse(json['created_at'])
            : (json['createdAt'] != null
                ? DateTime.tryParse(json['createdAt'])
                : null),
        lastModifiedBy: json['last_modified_by'] ?? json['lastModifiedBy'],
        lastModifiedAt: json['last_modified_at'] != null
            ? DateTime.tryParse(json['last_modified_at'])
            : (json['lastModifiedAt'] != null
                ? DateTime.tryParse(json['lastModifiedAt'])
                : null),
      );

  Map<String, dynamic> toJson() => {
        'created_by': createdBy,
        'created_at': createdAt?.toIso8601String(),
        'last_modified_by': lastModifiedBy,
        'last_modified_at': lastModifiedAt?.toIso8601String(),
      };
}
