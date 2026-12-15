/// Response models for the SPF Validator API.

/// API Response wrapper.
class SpfvalidatorResponse {
  final String status;
  final dynamic error;
  final SpfvalidatorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SpfvalidatorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SpfvalidatorResponse.fromJson(Map<String, dynamic> json) => SpfvalidatorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SpfvalidatorData.fromJson(json['data']) : null,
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

/// Response data for the SPF Validator API.

class SpfvalidatorData {
  String? host;
  bool? hasSpfRecord;
  num? dnsLookupsNum;
  num? rfcLookupsNum;
  String? spfRecord;
  List<SpfvalidatorDataSpfRecordsListItem>? spfRecordsList;
  List<String>? domainsExtracted;
  SpfvalidatorDataAuthorizedIps? authorizedIps;
  List<dynamic>? issuesFound;
  bool? spfValid;
  bool? hasIssues;
  bool? macrosFound;
  bool? ipPass;
  num? elapsedMs;
  String? allQualifier;
  String? effectiveAllQualifier;
  String? allQualifierSource;
  num? riskScore;
  String? riskLevel;

  SpfvalidatorData({
    this.host,
    this.hasSpfRecord,
    this.dnsLookupsNum,
    this.rfcLookupsNum,
    this.spfRecord,
    this.spfRecordsList,
    this.domainsExtracted,
    this.authorizedIps,
    this.issuesFound,
    this.spfValid,
    this.hasIssues,
    this.macrosFound,
    this.ipPass,
    this.elapsedMs,
    this.allQualifier,
    this.effectiveAllQualifier,
    this.allQualifierSource,
    this.riskScore,
    this.riskLevel,
  });

  factory SpfvalidatorData.fromJson(Map<String, dynamic> json) => SpfvalidatorData(
      host: json['host'],
      hasSpfRecord: json['has_spf_record'],
      dnsLookupsNum: json['dns_lookups_num'],
      rfcLookupsNum: json['rfc_lookups_num'],
      spfRecord: json['spf_record'],
      spfRecordsList: (json['spf_records_list'] as List?)?.map((e) => SpfvalidatorDataSpfRecordsListItem.fromJson(e)).toList(),
      domainsExtracted: (json['domains_extracted'] as List?)?.cast<String>(),
      authorizedIps: json['authorized_ips'] != null ? SpfvalidatorDataAuthorizedIps.fromJson(json['authorized_ips']) : null,
      issuesFound: (json['issues_found'] as List?)?.cast<dynamic>(),
      spfValid: json['spf_valid'],
      hasIssues: json['has_issues'],
      macrosFound: json['macros_found'],
      ipPass: json['ip_pass'],
      elapsedMs: json['elapsed_ms'],
      allQualifier: json['all_qualifier'],
      effectiveAllQualifier: json['effective_all_qualifier'],
      allQualifierSource: json['all_qualifier_source'],
      riskScore: json['risk_score'],
      riskLevel: json['risk_level'],
    );
}

class SpfvalidatorDataSpfRecordsListItem {
  String? origin;
  String? record;
  num? charsNum;
  bool? useMacro;
  List<String>? domains;
  SpfvalidatorDataSpfRecordsListItemAuthorizedIps? authorizedIps;

  SpfvalidatorDataSpfRecordsListItem({
    this.origin,
    this.record,
    this.charsNum,
    this.useMacro,
    this.domains,
    this.authorizedIps,
  });

  factory SpfvalidatorDataSpfRecordsListItem.fromJson(Map<String, dynamic> json) => SpfvalidatorDataSpfRecordsListItem(
      origin: json['origin'],
      record: json['record'],
      charsNum: json['chars_num'],
      useMacro: json['use_macro'],
      domains: (json['domains'] as List?)?.cast<String>(),
      authorizedIps: json['authorized_ips'] != null ? SpfvalidatorDataSpfRecordsListItemAuthorizedIps.fromJson(json['authorized_ips']) : null,
    );
}

class SpfvalidatorDataSpfRecordsListItemAuthorizedIps {
  List<String>? ipv4;

  SpfvalidatorDataSpfRecordsListItemAuthorizedIps({
    this.ipv4,
  });

  factory SpfvalidatorDataSpfRecordsListItemAuthorizedIps.fromJson(Map<String, dynamic> json) => SpfvalidatorDataSpfRecordsListItemAuthorizedIps(
      ipv4: (json['ipv4'] as List?)?.cast<String>(),
    );
}

class SpfvalidatorDataAuthorizedIps {
  List<String>? ipv4;
  List<dynamic>? ipv6;

  SpfvalidatorDataAuthorizedIps({
    this.ipv4,
    this.ipv6,
  });

  factory SpfvalidatorDataAuthorizedIps.fromJson(Map<String, dynamic> json) => SpfvalidatorDataAuthorizedIps(
      ipv4: (json['ipv4'] as List?)?.cast<String>(),
      ipv6: (json['ipv6'] as List?)?.cast<dynamic>(),
    );
}

class SpfvalidatorRequest {
  String domain;

  SpfvalidatorRequest({
    required this.domain,
  });

  Map<String, dynamic> toJson() => {
      'domain': domain,
    };
}
