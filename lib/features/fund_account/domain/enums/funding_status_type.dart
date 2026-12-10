enum FundingStatusType {
  success,
  pending,
  failed;

  static FundingStatusType fromApi(String? value) => switch (value?.toLowerCase()) {
        'success' => FundingStatusType.success,
        'failed' => FundingStatusType.failed,
        _ => FundingStatusType.pending,
      };
}