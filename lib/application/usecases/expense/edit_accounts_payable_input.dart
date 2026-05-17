/// 未払金の手動上書き・メモ更新用（将来の編集ユースケース向け）。
class EditAccountsPayableInput {
  final DateTime? calculatedDueDate;
  final String? memo;

  const EditAccountsPayableInput({
    this.calculatedDueDate,
    this.memo,
  });
}
