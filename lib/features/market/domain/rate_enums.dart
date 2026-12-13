/// Afghan market cities supported in the first release.
enum MarketCity {
  herat('herat'),
  kabul('kabul'),
  kandahar('kandahar'),
  mazarSharif('mazar_sharif');

  const MarketCity(this.id);

  /// Stable identifier used in Firestore documents.
  final String id;

  static MarketCity? fromId(String id) {
    for (final city in MarketCity.values) {
      if (city.id == id) return city;
    }
    return null;
  }
}

/// What kind of rate this is. Buy/sell are separate fields of a rate.
enum RateType {
  global('global'),
  bank('bank'),
  market('market'),
  adminManual('admin_manual');

  const RateType(this.id);

  final String id;

  static RateType? fromId(String id) {
    for (final type in RateType.values) {
      if (type.id == id) return type;
    }
    return null;
  }
}

/// Trust/freshness state of a rate. The UI must handle every case.
enum RateStatus {
  /// Confirmed by enough independent sources.
  verified('verified'),

  /// Only one source; shown with a "single source" label.
  singleSource('single_source'),

  /// Entered manually by an admin.
  manual('manual'),

  /// Older than the allowed age; always shown with an "outdated" label.
  stale('stale'),

  /// No valid rate exists. Nothing is shown except "information not available".
  unavailable('unavailable'),

  /// Test data. Must always be labeled as sample/unreal, never as real.
  sample('sample');

  const RateStatus(this.id);

  final String id;

  /// Whether this status carries numeric values.
  bool get hasValues => this != RateStatus.unavailable;

  /// Whether a real source name and publish time are mandatory.
  bool get requiresAttribution =>
      this == RateStatus.verified ||
      this == RateStatus.singleSource ||
      this == RateStatus.manual ||
      this == RateStatus.stale;

  static RateStatus? fromId(String id) {
    for (final status in RateStatus.values) {
      if (status.id == id) return status;
    }
    return null;
  }
}
