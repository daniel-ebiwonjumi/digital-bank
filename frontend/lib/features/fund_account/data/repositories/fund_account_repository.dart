import 'package:digital_bank/features/fund_account/domain/enums/funding_method.dart';
import 'package:digital_bank/features/fund_account/models/funding_session.dart';
import 'package:digital_bank/features/fund_account/models/funding_status.dart';


/// Implemented by [FundAccountRepositoryImpl] (real API) and
/// [MockFundAccountRepository] (no network). Both throw `Failure` on errors.
abstract interface class FundAccountRepository {
  /// Starts a funding session for [amountInNaira].
  Future<FundingSession>? initializeFunding({
    required double amountInNaira,
    required FundingMethod method,
  });

  /// Asks the backend for the current status of a funding session.
  Future<FundingStatus> verifyFunding(String reference);
}