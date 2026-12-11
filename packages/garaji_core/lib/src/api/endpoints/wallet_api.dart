import '../../models/wallet/wallet.dart';
import '../api_client.dart';
import '../api_envelope.dart';
import '../multipart.dart';
import '_parsers.dart';

class WalletApi {
  const WalletApi(this._client);

  final ApiClient _client;

  Future<WalletSummary> summary() async {
    final res =
        await _client.get<Map<String, dynamic>>('/wallet', parse: asMap);
    return WalletSummary.fromJson(res.data);
  }

  Future<Paginated<LedgerEntry>> ledger({int page = 1}) async {
    final res = await _client.get<List<LedgerEntry>>(
      '/wallet/ledger',
      query: {'page': page},
      parse: (data) => asList(data, LedgerEntry.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<RechargeResult> redeemCode(String code) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/wallet/recharge/code',
      body: {'code': code},
      parse: asMap,
    );
    return RechargeResult.fromJson(res.data);
  }

  Future<List<BankAccount>> bankAccounts() async {
    final res = await _client.get<List<BankAccount>>(
      '/wallet/bank-accounts',
      parse: (data) => asList(data, BankAccount.fromJson),
    );
    return res.data;
  }

  Future<RechargeRequest> submitBankRecharge({
    required int bankAccountId,
    required int amount,
    required String receiptPath,
  }) async {
    final form = (MultipartBuilder()
          ..field('bank_account_id', bankAccountId)
          ..field('amount', amount)
          ..file('receipt', receiptPath))
        .build();
    final res = await _client.upload<Map<String, dynamic>>(
      '/wallet/recharge/bank',
      form: form,
      parse: asMap,
    );
    return RechargeRequest.fromJson(res.data);
  }

  Future<Paginated<RechargeRequest>> rechargeRequests({int page = 1}) async {
    final res = await _client.get<List<RechargeRequest>>(
      '/wallet/recharge/requests',
      query: {'page': page},
      parse: (data) => asList(data, RechargeRequest.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<Paginated<WithdrawalRequest>> withdrawals({int page = 1}) async {
    final res = await _client.get<List<WithdrawalRequest>>(
      '/wallet/withdrawals',
      query: {'page': page},
      parse: (data) => asList(data, WithdrawalRequest.fromJson),
    );
    return Paginated(
      items: res.data,
      page: res.meta.pagination ??
          PageInfo(page: page, perPage: 25, total: res.data.length,
              hasMore: false,),
    );
  }

  Future<WithdrawalRequest> requestWithdrawal({
    required int amount,
    required String bankName,
    required String accountNumber,
    required String accountHolder,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/wallet/withdrawals',
      body: {
        'amount': amount,
        'bank_name': bankName,
        'account_number': accountNumber,
        'account_holder': accountHolder,
      },
      parse: asMap,
    );
    return WithdrawalRequest.fromJson(res.data);
  }
}
