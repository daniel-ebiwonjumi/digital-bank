import 'package:digital_bank/core/app_exceptions/api_exception.dart';
import 'package:digital_bank/features/fund_account/data/repositories/fund_account_repository.dart';
import 'package:digital_bank/features/fund_account/data/services/fund_account_service.dart';
import 'package:digital_bank/features/fund_account/domain/enums/funding_method.dart';
import 'package:digital_bank/features/fund_account/models/funding_session.dart';
import 'package:digital_bank/features/fund_account/models/funding_status.dart';

class FundAccountRepositoryImpl implements FundAccountRepository {
  const FundAccountRepositoryImpl(this._service);

  final FundAccountService _service;

  @override
  Future<FundingSession> initializeFunding({
    required double amountInNaira,
    required FundingMethod method,
  }) {
    try {
      return _service.initializeFunding(
        amountInNaira: amountInNaira,
        method: method,
      );
    } on ApiException {
      rethrow;
    }
  }

  @override
  Future<FundingStatus> verifyFunding(String reference) {
    try {
      return _service.verify(reference);
    } on ApiException {
      rethrow;
    }
  }
}
