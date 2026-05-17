import 'package:hi_accounting/domain/value_objects/adjustment_reason.dart';

class BulkSettleInput {
  final String paymentMethodSettingId;
  final List<String> selectedPayableIds;
  final DateTime paidDate;
  final int paidAmount;
  final String bankAccountName;
  final AdjustmentReason? adjustmentReason;
  final String? adjustmentMemo;

  const BulkSettleInput({
    required this.paymentMethodSettingId,
    required this.selectedPayableIds,
    required this.paidDate,
    required this.paidAmount,
    required this.bankAccountName,
    this.adjustmentReason,
    this.adjustmentMemo,
  });
}
