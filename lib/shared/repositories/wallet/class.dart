// Wallet class
class Wallet {
  final double balance;
  final DateTime? asOf;
  final String? lastSeq;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Set<String> journalEntryIds;

  Wallet({
    required this.balance,
    this.asOf,
    this.lastSeq,
    this.createdAt,
    this.updatedAt,
    Set<String>? journalEntryIds,
  }) : journalEntryIds = journalEntryIds ?? {};

  factory Wallet.fromJson(Map<String, dynamic> json) => Wallet(
        balance: (json['balance'] ?? 0).toDouble(),
        asOf: json['asOf'] != null ? DateTime.parse(json['asOf']) : null,
        lastSeq: json['lastSeq'],
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'])
            : null,
        updatedAt: json['updatedAt'] != null
            ? DateTime.parse(json['updatedAt'])
            : null,
        journalEntryIds: Set<String>.from(json['journalEntryIds'] ?? []),
      );

  Map<String, dynamic> toJson() => {
        'balance': balance,
        'asOf': asOf?.toIso8601String(),
        'lastSeq': lastSeq,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
        'journalEntryIds': journalEntryIds.toList(),
      };
}
