import 'package:digital_bank/core/config/api_config.dart';
import 'package:digital_bank/features/fund_account/domain/enums/funding_method.dart';
import 'package:digital_bank/features/fund_account/models/funding_session.dart';
import 'package:digital_bank/features/fund_account/models/funding_status.dart';
import 'package:dio/dio.dart';


/// Raw API calls. No error mapping here; the repository does that.
class FundAccountService {
  const FundAccountService(this._dio);

  final Dio _dio;

  Future<FundingSession> initializeFunding({
    required double amountInNaira, //The backend will converts amouont to Kobo
    required FundingMethod method,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConfig.initializeFunding,
      data: {'amount': amountInNaira, 'channel': method.apiValue},
    );
    return FundingSession.fromJson(_bodyOf(response));
  }

  Future<FundingStatus> verify(String reference) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/wallet/fund/verify/${Uri.encodeComponent(reference)}',
    );
    return FundingStatus.fromJson(_bodyOf(response));
  }

  Map<String, dynamic> _bodyOf(Response<Map<String, dynamic>> response) {
    final data = response.data;
    if (data == null) throw const FormatException('Empty response body');
    return data;
  }
}