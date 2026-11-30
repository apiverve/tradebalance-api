/// Response models for the Trade Balance API.

/// API Response wrapper.
class TradebalanceResponse {
  final String status;
  final dynamic error;
  final TradebalanceData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TradebalanceResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TradebalanceResponse.fromJson(Map<String, dynamic> json) => TradebalanceResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TradebalanceData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Trade Balance API.

class TradebalanceData {
  String? yearMonth;
  num? year;
  num? month;
  num? exports;
  num? imports;
  num? balance;
  String? unit;
  String? exportsFormatted;
  String? importsFormatted;
  String? balanceFormatted;
  String? tradeStatus;
  String? updatedAt;
  String? previousYearMonth;
  num? previousBalance;
  num? exportsChange1m;
  num? importsChange1m;
  num? balanceChange1m;
  num? exportsChange12m;
  num? importsChange12m;
  num? balanceChange12m;
  num? exports12m;
  num? imports12m;
  num? balance12m;
  List<TradebalanceDataHistoryItem>? history;

  TradebalanceData({
    this.yearMonth,
    this.year,
    this.month,
    this.exports,
    this.imports,
    this.balance,
    this.unit,
    this.exportsFormatted,
    this.importsFormatted,
    this.balanceFormatted,
    this.tradeStatus,
    this.updatedAt,
    this.previousYearMonth,
    this.previousBalance,
    this.exportsChange1m,
    this.importsChange1m,
    this.balanceChange1m,
    this.exportsChange12m,
    this.importsChange12m,
    this.balanceChange12m,
    this.exports12m,
    this.imports12m,
    this.balance12m,
    this.history,
  });

  factory TradebalanceData.fromJson(Map<String, dynamic> json) => TradebalanceData(
      yearMonth: json['yearMonth'],
      year: json['year'],
      month: json['month'],
      exports: json['exports'],
      imports: json['imports'],
      balance: json['balance'],
      unit: json['unit'],
      exportsFormatted: json['exportsFormatted'],
      importsFormatted: json['importsFormatted'],
      balanceFormatted: json['balanceFormatted'],
      tradeStatus: json['tradeStatus'],
      updatedAt: json['updatedAt'],
      previousYearMonth: json['previousYearMonth'],
      previousBalance: json['previousBalance'],
      exportsChange1m: json['exportsChange1m'],
      importsChange1m: json['importsChange1m'],
      balanceChange1m: json['balanceChange1m'],
      exportsChange12m: json['exportsChange12m'],
      importsChange12m: json['importsChange12m'],
      balanceChange12m: json['balanceChange12m'],
      exports12m: json['exports12m'],
      imports12m: json['imports12m'],
      balance12m: json['balance12m'],
      history: (json['history'] as List?)?.map((e) => TradebalanceDataHistoryItem.fromJson(e)).toList(),
    );
}

class TradebalanceDataHistoryItem {
  String? yearMonth;
  num? exports;
  num? imports;
  num? balance;

  TradebalanceDataHistoryItem({
    this.yearMonth,
    this.exports,
    this.imports,
    this.balance,
  });

  factory TradebalanceDataHistoryItem.fromJson(Map<String, dynamic> json) => TradebalanceDataHistoryItem(
      yearMonth: json['yearMonth'],
      exports: json['exports'],
      imports: json['imports'],
      balance: json['balance'],
    );
}

class TradebalanceRequest {
  String? date;
  bool? history;
  bool? changes;

  TradebalanceRequest({
    this.date,
    this.history,
    this.changes,
  });

  Map<String, dynamic> toJson() => {
      if (date != null) 'date': date,
      if (history != null) 'history': history,
      if (changes != null) 'changes': changes,
    };
}
