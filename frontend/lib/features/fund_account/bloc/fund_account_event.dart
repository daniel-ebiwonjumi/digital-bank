import 'package:digital_bank/features/fund_account/domain/enums/funding_method.dart';
import 'package:equatable/equatable.dart';

sealed class FundAccountEvent extends Equatable {
  const FundAccountEvent();

  @override
  List<Object?> get props => [];
}

final class FundingSubmitted extends FundAccountEvent {
  const FundingSubmitted({required this.amountInNaira, required this.method});

  final double amountInNaira;
  final FundingMethod method;

  @override
  List<Object?> get props => [amountInNaira, method];
}


final class PaymentWindowClosed extends FundAccountEvent {
  const PaymentWindowClosed();
}