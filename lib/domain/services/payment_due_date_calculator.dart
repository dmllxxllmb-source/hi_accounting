import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';

class PaymentDueDateCalculator {
  DateTime calculate({
    required DateTime useDate,
    required PaymentMethodSetting setting,
  }) {
    switch (setting.type) {
      case PaymentMethod.creditCard:
        return _calculateCreditCardDueDate(useDate, setting);
      case PaymentMethod.bankTransfer:
        return _calculateBankTransferDueDate(useDate, setting);
      default:
        throw ArgumentError(
            'Payment method does not require due date calculation');
    }
  }

  DateTime _calculateCreditCardDueDate(
      DateTime useDate, PaymentMethodSetting setting) {
    if (setting.closingDay == null) {
      throw ArgumentError('Credit card setting must have closing day');
    }

    final closingDay = setting.closingDay!;
    final paymentDueDay = setting.paymentDueDay;
    final monthOffset = setting.paymentDueMonthOffset;

    // Find the closing date for the use date
    DateTime closingDate;
    final useDateDay = useDate.day;

    if (useDateDay <= closingDay) {
      // Use date is on or before closing day -> same month closing
      closingDate = DateTime(useDate.year, useDate.month, closingDay);
    } else {
      // Use date is after closing day -> next month closing
      final nextMonth = useDate.month == 12 ? 1 : useDate.month + 1;
      final nextYear = useDate.month == 12 ? useDate.year + 1 : useDate.year;
      closingDate = DateTime(nextYear, nextMonth, closingDay);
    }

    // Calculate payment due date
    final paymentMonth = closingDate.month + monthOffset;
    final paymentYear = closingDate.year + (paymentMonth > 12 ? 1 : 0);
    final adjustedPaymentMonth =
        paymentMonth > 12 ? paymentMonth - 12 : paymentMonth;

    // Handle last day of month for payment due date
    int actualPaymentDueDay = paymentDueDay;
    final lastDayOfMonth =
        DateTime(paymentYear, adjustedPaymentMonth + 1, 0).day;
    if (paymentDueDay > lastDayOfMonth) {
      actualPaymentDueDay = lastDayOfMonth;
    }

    return DateTime(paymentYear, adjustedPaymentMonth, actualPaymentDueDay);
  }

  DateTime _calculateBankTransferDueDate(
      DateTime useDate, PaymentMethodSetting setting) {
    final paymentDueDay = setting.paymentDueDay;
    final monthOffset = setting.paymentDueMonthOffset;

    // For bank transfer, there's no closing day
    // Payment is due on the specified day of the target month
    DateTime paymentDate;

    if (monthOffset == 0) {
      // Due in the same month
      final lastDayOfMonth = DateTime(useDate.year, useDate.month + 1, 0).day;
      final actualPaymentDueDay =
          paymentDueDay > lastDayOfMonth ? lastDayOfMonth : paymentDueDay;

      paymentDate = DateTime(useDate.year, useDate.month, actualPaymentDueDay);

      // If use date is after the payment due date, move to next month
      if (useDate.isAfter(paymentDate)) {
        paymentDate =
            DateTime(useDate.year, useDate.month + 1, actualPaymentDueDay);
      }
    } else {
      // Due in future months
      final targetMonth = useDate.month + monthOffset;
      final targetYear = useDate.year + (targetMonth > 12 ? 1 : 0);
      final adjustedTargetMonth =
          targetMonth > 12 ? targetMonth - 12 : targetMonth;

      final lastDayOfTargetMonth =
          DateTime(targetYear, adjustedTargetMonth + 1, 0).day;
      final actualPaymentDueDay = paymentDueDay > lastDayOfTargetMonth
          ? lastDayOfTargetMonth
          : paymentDueDay;

      paymentDate =
          DateTime(targetYear, adjustedTargetMonth, actualPaymentDueDay);
    }

    return paymentDate;
  }
}
