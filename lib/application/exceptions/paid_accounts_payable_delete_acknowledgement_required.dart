/// 銀行振込・カードかつ支払済みの未払金を削除する際、UI で警告したうえで再実行する必要がある。
class PaidAccountsPayableDeleteAcknowledgementRequired implements Exception {
  const PaidAccountsPayableDeleteAcknowledgementRequired();

  @override
  String toString() =>
      'この未払金は決済済みです。削除する場合は確認後に再度実行してください。';
}
