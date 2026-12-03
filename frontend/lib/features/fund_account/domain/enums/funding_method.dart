enum FundingMethod {
  card(apiValue: 'card', label: 'Card', description: 'Pay with your debit card'),
  bankTransfer(apiValue: 'bank_transfer', label: 'Bank transfer', description: 'Transfer from your bank app');

  const FundingMethod({required this.apiValue, required this.label, required this.description});

  final String apiValue;
  final String label;
  final String description;
}