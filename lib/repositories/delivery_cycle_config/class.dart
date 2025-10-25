// DeliveryCycleConfig class
class DeliveryCycleConfig {
  final String start; // HH:mm format
  final String end; // HH:mm format
  final Duration cycle;
  final bool enabled;
  final bool autoApproveRouteSuggestions;
  final String zoneId;

  DeliveryCycleConfig({
    this.start = '06:00',
    this.end = '20:00',
    this.cycle = const Duration(minutes: 1),
    this.enabled = false,
    this.autoApproveRouteSuggestions = false,
    this.zoneId = 'Asia/Kolkata',
  });

  factory DeliveryCycleConfig.fromJson(Map<String, dynamic> json) =>
      DeliveryCycleConfig(
        start: json['start'] ?? '06:00',
        end: json['end'] ?? '20:00',
        cycle: _parseDuration(json['cycle'] ?? 'PT1M'),
        enabled: json['enabled'] ?? false,
        autoApproveRouteSuggestions:
            json['autoApproveRouteSuggestions'] ?? false,
        zoneId: json['zoneId'] ?? 'Asia/Kolkata',
      );

  Map<String, dynamic> toJson() => {
        'start': start,
        'end': end,
        'cycle': cycle.toString(), // ISO 8601 duration
        'enabled': enabled,
        'autoApproveRouteSuggestions': autoApproveRouteSuggestions,
        'zoneId': zoneId,
      };

  // Helper method to parse duration from string
  static Duration _parseDuration(String durationStr) {
    final trimmed = durationStr.trim().toUpperCase();

    // Handle ISO 8601 like PT1M
    if (trimmed.startsWith('PT')) {
      final minutesMatch = RegExp(r'(\d+)M').firstMatch(trimmed);
      if (minutesMatch != null) {
        return Duration(minutes: int.parse(minutesMatch.group(1)!));
      }
      final hoursMatch = RegExp(r'(\d+)H').firstMatch(trimmed);
      if (hoursMatch != null) {
        return Duration(hours: int.parse(hoursMatch.group(1)!));
      }
    }

    // Handle custom formats like "5M" or "1H"
    if (trimmed.endsWith('M')) {
      final value = int.tryParse(trimmed.substring(0, trimmed.length - 1));
      if (value != null) {
        return Duration(minutes: value);
      }
    } else if (trimmed.endsWith('H')) {
      final value = int.tryParse(trimmed.substring(0, trimmed.length - 1));
      if (value != null) {
        return Duration(hours: value);
      }
    }

    return const Duration(minutes: 1); // Default
  }

  // Convert to cron expression (simplified version)
  String toCron() {
    final startParts = start.split(':');
    final endParts = end.split(':');
    final startHour = int.parse(startParts[0]);
    final endHour = int.parse(endParts[0]) - 1;
    final minute = int.parse(startParts[1]);
    final minutes = cycle.inMinutes;

    if (minutes <= 0) {
      throw ArgumentError('Cycle must be > 0');
    }
    if (endHour < startHour) {
      throw ArgumentError('endTime must be after startTime');
    }

    if (minutes < 60) {
      if (60 % minutes != 0) {
        throw ArgumentError('Cycle must evenly divide 60 minutes');
      }
      final minuteField = (minutes == 1) ? '*' : '*/$minutes';
      return '$minuteField $startHour-$endHour * * *';
    }

    if (minutes % 60 == 0) {
      final hours = minutes ~/ 60;
      if (hours == 24) {
        return '$minute $startHour * * *';
      }
      if (24 % hours == 0) {
        return '$minute $startHour-$endHour/$hours * * *';
      }
    }

    throw ArgumentError('Unsupported cycle');
  }
}
