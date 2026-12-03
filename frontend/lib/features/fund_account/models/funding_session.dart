import 'package:equatable/equatable.dart';

/// Response of POST /wallet/fund/initialize.
class FundingSession extends Equatable {
  const FundingSession({
    required this.authorizationUrl,
    required this.reference,
  });

  /// Throws [FormatException] if the response is malformed or the checkout
  /// URL is not https.
  factory FundingSession.fromJson(Map<String, dynamic> json) {
    final url = json['authorizationUrl'];
    final reference = json['reference'];

    if (url is! String || reference is! String || reference.isEmpty) {
      throw const FormatException('Invalid funding session');
    }

    final uri = Uri.tryParse(url);
    if (uri == null || uri.scheme != 'https') {
      throw const FormatException('Checkout URL must use https');
    }

    return FundingSession(authorizationUrl: url, reference: reference);
  }

  final String authorizationUrl;
  final String reference;

  @override
  List<Object?> get props => [authorizationUrl, reference];
}

