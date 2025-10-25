class ContactOptions {
  String? email;
  String? phone;

  ContactOptions({
    this.email,
    this.phone,
  });

  factory ContactOptions.fromJson(Map<String, dynamic> json) => ContactOptions(
        email: json['email'],
        phone: json['phone'],
      );

  Map<String, dynamic> toJson() => {
        'email': email,
        'phone': phone,
      };

  // Copy with method for immutability
  ContactOptions copyWith({
    String? email,
    String? phone,
  }) {
    return ContactOptions(
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  // Validation helper methods
  bool isValidEmail() {
    if (email == null || email!.isEmpty) return false;
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email!);
  }

  bool isValidPhone() {
    return phone != null && phone!.trim().isNotEmpty;
  }

  bool isValid() {
    return isValidEmail() && isValidPhone();
  }
}
