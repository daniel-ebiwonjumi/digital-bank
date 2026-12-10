import 'package:digital_bank/features/fund_account/domain/enums/funding_status_type.dart';
import 'package:equatable/equatable.dart';

class FundingStatus extends Equatable {
  const FundingStatus({required this.reference, required this.type});

  factory FundingStatus.fromJson(Map<String, dynamic> json) {
    final reference = json['reference'];
    if (reference is! String || reference.isEmpty) {
      throw const FormatException('Invalid funding status');
    }

    final status = json['status'];
    return FundingStatus(
      reference: reference,
      type: FundingStatusType.fromApi(status is String ? status : null),
    );
  }

  final String reference;
  final FundingStatusType type;

  @override
  List<Object?> get props => [reference, type];
}
