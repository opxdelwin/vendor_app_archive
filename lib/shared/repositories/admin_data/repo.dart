import 'package:mysanji_vendor_app/shared/services/api_client.dart';

import 'class.dart';

// AdminData doesn't need CRUD operations as it's embedded in other documents
// This is a utility repository for common operations if needed
class AdminDataRepository extends BaseRepository<AdminData> {
  // Helper methods for AdminData if needed in the future

  /// Create AdminData with current timestamp and user
  static AdminData createNew(String userId) {
    return AdminData(
      createdBy: userId,
      createdAt: DateTime.now(),
    );
  }

  /// Update AdminData with modified timestamp and user
  static AdminData updateExisting(AdminData? existing, String userId) {
    return AdminData(
      createdBy: existing?.createdBy,
      createdAt: existing?.createdAt,
      lastModifiedBy: userId,
      lastModifiedAt: DateTime.now(),
    );
  }

  /// Create AdminData from existing with new modification
  static AdminData modify(AdminData existing, String userId) {
    return AdminData(
      createdBy: existing.createdBy,
      createdAt: existing.createdAt,
      lastModifiedBy: userId,
      lastModifiedAt: DateTime.now(),
    );
  }

  @override
  String get endpoint => 'admin-data';

  @override
  AdminData fromJson(Map<String, dynamic> json) {
    return AdminData.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(AdminData item) {
    return item.toJson();
  }
}
