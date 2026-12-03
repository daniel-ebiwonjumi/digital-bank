enum FundingMethod {
  card('card', 'Card', 'Pay with your debit card'),
  bankTransfer('bank_transfer', 'Bank transfer', 'Transfer from your bank app');

  const FundingMethod(this.apiValue, this.label, this.description);

  /// Sent to the backend as `channel`.
  final String apiValue;
  final String label;
  final String description;
}