import '../../services/api_client.dart';
import 'class.dart';

/// Repository for ContactOptions operations
/// Simplified to match Java model with only email and phone fields
class ContactOptionsRepository extends BaseRepository<ContactOptions> {
  // Helper method to parse contact options data
  ContactOptions parseContactOptions(Map<String, dynamic> json) =>
      ContactOptions.fromJson(json);

  @override
  String get endpoint => 'contact-options';

  @override
  ContactOptions fromJson(Map<String, dynamic> json) {
    return ContactOptions.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(ContactOptions item) {
    return item.toJson();
  }
}
