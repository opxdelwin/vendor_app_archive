import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mysanji_vendor_app/shared/repositories/contact_options/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/delivery_agent/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/delivery_agent/vehicle_details.dart';
import 'package:mysanji_vendor_app/shared/services/api_client.dart';
import 'package:mysanji_vendor_app/shared/services/image_upload_service.dart';

class DeliveryAgentRepository extends BaseRepository<DeliveryAgent> {
  @override
  String get endpoint => 'delivery-agents';

  @override
  DeliveryAgent fromJson(Map<String, dynamic> json) =>
      DeliveryAgent.fromJson(json);

  @override
  Map<String, dynamic> toJson(DeliveryAgent item) => item.toJson();

  // Create delivery agent with Spring Boot compatible request
  Future<DeliveryAgent> create(
    DeliveryAgent item,
    PlatformFile idImage,
    PlatformFile licenseImage,
  ) async {
    if (item.contactOptions.email == null ||
        item.contactOptions.email!.isEmpty) {
      throw Exception('Email is required to create a delivery agent');
    }

    final fbUser = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: item.contactOptions.email!,
      password: 'DefaultPassword123!',
    );

    item = item.copyWith(authUserId: fbUser.user!.uid);

    // Upload ID images to Firebase Storage if available
    final uploadResponse = await ImageUploadService.uploadDriverDocuments(
      driverId: item.authUserId,
      aadharImageFile: idImage,
      dlImageFile: licenseImage,
    );

    if (uploadResponse['driving_license'] != null) {
      item = item.copyWith(
        vehicleDetails: item.vehicleDetails.copyWith(
          drivingLicenseImageUrl: uploadResponse['driving_license'],
        ),
      );
    }
    if (uploadResponse['aadhar_card'] != null) {
      item = item.copyWith(
        vehicleDetails: item.vehicleDetails.copyWith(
          idCardImageUrl: uploadResponse['aadhar_card'],
        ),
      );
    }

    final response = await ApiClient.post(endpoint, item.toCreateRequest());
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] as Map<String, dynamic>);
    }
    throw Exception(response.error ?? 'Failed to create delivery agent');
  }

  // Get available agents
  Future<List<DeliveryAgent>> getAvailableAgents() async {
    return getAll(filters: {'is_available': 'true'});
  }

  // Get agents by availability status
  Future<List<DeliveryAgent>> getByAvailability(bool isAvailable) async {
    return getAll(filters: {'is_available': isAvailable.toString()});
  }

  // Get agents by vehicle type
  Future<List<DeliveryAgent>> getByVehicleType(String vehicleType) async {
    return getAll(filters: {'vehicle_type': vehicleType});
  }

  // Get agents with capacity >= specified amount
  Future<List<DeliveryAgent>> getByMinCapacity(double minCapacityInKg) async {
    return getAll(filters: {'min_capacity': minCapacityInKg.toString()});
  }

  // Get agents by Firebase user ID
  Future<DeliveryAgent?> getByFirebaseUserId(String firebaseUserId) async {
    final agents = await getAll(filters: {'firebase_user_id': firebaseUserId});
    return agents.isNotEmpty ? agents.first : null;
  }

  // Update agent availability
  Future<DeliveryAgent> updateAvailability(
      String agentId, bool isAvailable) async {
    final response = await ApiClient.patch('$endpoint/$agentId', {
      'is_available': isAvailable,
    });
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] as Map<String, dynamic>);
    }
    throw Exception(response.error ?? 'Failed to update agent availability');
  }

  // Update vehicle details
  Future<DeliveryAgent> updateVehicleDetails(
    String agentId,
    VehicleDetails vehicleDetails,
  ) async {
    final response = await ApiClient.patch('$endpoint/$agentId', {
      'vehicle_details': vehicleDetails.toJson(),
    });
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] as Map<String, dynamic>);
    }
    throw Exception(response.error ?? 'Failed to update vehicle details');
  }

  // Update contact options
  Future<DeliveryAgent> updateContactOptions(
    String agentId,
    ContactOptions contactOptions,
  ) async {
    final response = await ApiClient.patch('$endpoint/$agentId', {
      'contact_options': contactOptions.toJson(),
    });
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] as Map<String, dynamic>);
    }
    throw Exception(response.error ?? 'Failed to update contact options');
  }

  // Search agents by name or phone
  Future<List<DeliveryAgent>> searchAgents(String query) async {
    return getAll(filters: {'search': query});
  }

  // Get agents assigned to specific orders (if your backend supports this)
  Future<List<DeliveryAgent>> getAssignedAgents() async {
    return getAll(filters: {'has_assignment': 'true'});
  }

  // Get unassigned agents
  Future<List<DeliveryAgent>> getUnassignedAgents() async {
    return getAll(filters: {'has_assignment': 'false'});
  }
}
