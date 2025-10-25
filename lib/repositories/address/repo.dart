import '../../services/api_client.dart';
import 'class.dart';

class AddressRepository extends BaseRepository<Address> {
  @override
  String get endpoint => 'addresses';

  @override
  Address fromJson(Map<String, dynamic> json) => Address.fromJson(json);

  @override
  Map<String, dynamic> toJson(Address item) => item.toJson();

  /// Get addresses by customer ID
  Future<List<Address>> getByCustomer(String customerId) async {
    return getAll(filters: {'customer_id': customerId});
  }

  /// Get default address for a customer
  Future<Address?> getDefaultAddress(String customerId) async {
    final addresses = await getAll(filters: {
      'customer_id': customerId,
      'is_default': 'true',
    });
    return addresses.isNotEmpty ? addresses.first : null;
  }

  /// Set address as default (and unset others)
  Future<Address> setAsDefault(String addressId, String customerId) async {
    final response = await ApiClient.patch('$endpoint/$addressId', {
      'is_default': true,
      'customer_id': customerId,
    });
    if (response.success && response.data != null) {
      return fromJson(response.data!['data'] as Map<String, dynamic>);
    }
    throw Exception(response.error ?? 'Failed to set address as default');
  }

  /// Search addresses by location (city, state, country)
  Future<List<Address>> searchByLocation(String query) async {
    return getAll(filters: {'location_search': query});
  }

  /// Get addresses within a geographic area
  Future<List<Address>> getWithinRadius({
    required double latitude,
    required double longitude,
    required double radiusKm,
  }) async {
    return getAll(filters: {
      'lat': latitude.toString(),
      'lng': longitude.toString(),
      'radius': radiusKm.toString(),
    });
  }

  /// Validate address format
  Future<bool> validateAddress(Address address) async {
    final response =
        await ApiClient.post('$endpoint/validate', address.toJson());
    return response.success && response.data?['valid'] == true;
  }
}
