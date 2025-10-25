import '../../services/api_client.dart';
import 'class.dart';

class WalletRepository extends BaseRepository<Wallet> {
  // Get wallet balance for a user
  Future<ApiResponse> getWalletBalance(String userId) async {
    return await ApiClient.get('wallets/$userId');
  }

  // Update wallet balance
  Future<ApiResponse> updateBalance(
      String userId, double amount, String type) async {
    return await ApiClient.put('wallets/$userId/balance', {
      'amount': amount,
      'transactionType': type, // 'credit' or 'debit'
    });
  }

  // Add money to wallet
  Future<ApiResponse> addMoney(String userId, double amount) async {
    return await updateBalance(userId, amount, 'credit');
  }

  // Deduct money from wallet
  Future<ApiResponse> deductMoney(String userId, double amount) async {
    return await updateBalance(userId, amount, 'debit');
  }

  // Get transaction history for wallet
  Future<ApiResponse> getTransactionHistory(
    String userId, {
    int page = 1,
    int limit = 20,
  }) async {
    return await ApiClient.get(
        'wallets/$userId/transactions?page=$page&limit=$limit');
  }

  // Helper method to parse wallet data
  Wallet parseWallet(Map<String, dynamic> json) => Wallet.fromJson(json);

  @override
  String get endpoint => 'wallets';

  @override
  Wallet fromJson(Map<String, dynamic> json) {
    return Wallet.fromJson(json);
  }

  @override
  Map<String, dynamic> toJson(Wallet item) {
    return item.toJson();
  }
}
