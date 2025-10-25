// Branch class
import '../admin_data/class.dart';
import '../contact_options/class.dart';
import '../delivery_config/class.dart';
import '../delivery_cycle_config/class.dart';

class Branch {
  final String id;
  final String name;
  final String addressId;
  List<String> supportedZipCodes;
  List<String> deliveryAgents;
  ContactOptions? contactOptions;
  DeliveryCycleConfig? deliveryCycleConfig;
  DeliveryConfig? deliveryConfig;
  AdminData? adminData;

  Branch({
    required this.id,
    required this.name,
    required this.addressId,
    this.supportedZipCodes = const [],
    List<String>? deliveryAgents,
    this.contactOptions,
    this.deliveryCycleConfig,
    this.deliveryConfig,
    this.adminData,
  }) : deliveryAgents = deliveryAgents ?? [];

  factory Branch.fromJson(Map<String, dynamic> json) => Branch(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        addressId: json['addressId'] ?? '',
        supportedZipCodes: List<String>.from(json['supportedZipCodes'] ?? []),
        deliveryAgents: List<String>.from(json['deliveryAgents'] ?? []),
        contactOptions: json['contactOptions'] != null
            ? ContactOptions.fromJson(json['contactOptions'])
            : null,
        deliveryCycleConfig: json['deliveryCycleConfig'] != null
            ? DeliveryCycleConfig.fromJson(json['deliveryCycleConfig'])
            : null,
        deliveryConfig: json['deliveryConfig'] != null
            ? DeliveryConfig.fromJson(json['deliveryConfig'])
            : null,
        adminData: json['adminData'] != null
            ? AdminData.fromJson(json['adminData'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'addressId': addressId,
        'supportedZipCodes': supportedZipCodes,
        'deliveryAgents': deliveryAgents,
        'contactOptions': contactOptions?.toJson(),
        'deliveryCycleConfig': deliveryCycleConfig?.toJson(),
        'deliveryConfig': deliveryConfig?.toJson(),
        'adminData': adminData?.toJson(),
      };

  // Helper methods to match Spring Boot functionality
  String? dequeueDeliveryAgent() {
    if (deliveryAgents.isEmpty) {
      return null;
    }
    return deliveryAgents.removeAt(0);
  }

  String? peekNextDeliveryAgent() {
    if (deliveryAgents.isEmpty) {
      return null;
    }
    return deliveryAgents.first;
  }

  void enqueueDeliveryAgent(String? deliveryAgentId) {
    if (deliveryAgentId == null || deliveryAgentId.isEmpty) {
      return;
    }
    deliveryAgents.remove(deliveryAgentId);
    deliveryAgents.add(deliveryAgentId);
  }

  void removeDeliveryAgent(String? deliveryAgentId) {
    if (deliveryAgentId == null || deliveryAgentId.isEmpty) {
      return;
    }
    deliveryAgents.remove(deliveryAgentId);
  }
}
