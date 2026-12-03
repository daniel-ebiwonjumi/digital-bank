enum FundingStatusType {
  success,
  pending,
  failed;

  /// Anything unrecognised is treated as pending, so the app never shows
  /// "success" unless the backend says so explicitly.
  static FundingStatusType fromApi(String? value) => switch (value) {
        'success' => FundingStatusType.success,
        'failed' => FundingStatusType.failed,
        _ => FundingStatusType.pending,
      };
}