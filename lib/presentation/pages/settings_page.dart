import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/usecases/category/category_inputs.dart';
import 'package:hi_accounting/application/usecases/settings/payment_method_setting_inputs.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/presentation/providers/expense_providers.dart';
import 'package:hi_accounting/presentation/providers/settings_providers.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  void _bumpMasters(WidgetRef ref) {
    ref.read(settingsMasterRefreshProvider.notifier).state++;
    ref.invalidate(expenseFormCategoriesProvider);
    ref.invalidate(expenseFormSettingsProvider);
    ref.invalidate(expenseListFilterSettingsProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('設定'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: '勘定科目'),
              Tab(text: '支払手段'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _CategoryTab(onMastersChanged: () => _bumpMasters(ref)),
            _PaymentMethodTab(onMastersChanged: () => _bumpMasters(ref)),
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends ConsumerWidget {
  const _CategoryTab({required this.onMastersChanged});

  final VoidCallback onMastersChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(categoriesMasterListProvider);

    return listAsync.when(
      data: (list) => Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: FilledButton.icon(
                onPressed: () => _showCategoryForm(context, ref, null),
                icon: const Icon(Icons.add),
                label: const Text('追加'),
              ),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('カテゴリがありません'))
                : ListView.separated(
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      final c = list[i];
                      return ListTile(
                        title: Text(c.name),
                        subtitle: Text(
                          '${c.type.displayName} / 按分: '
                          '${c.isDeductible ? '${(c.deductibleRate * 100).toStringAsFixed(0)}%' : '—'}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () =>
                                  _showCategoryForm(context, ref, c),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _confirmDelete(context, ref, c),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('読み込み失敗: $e')),
    );
  }

  Future<void> _showCategoryForm(
    BuildContext context,
    WidgetRef ref,
    Category? existing,
  ) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final rateController = TextEditingController(
      text: existing != null
          ? existing.deductibleRate.toString()
          : '1.0',
    );
    TransactionType type = existing?.type ?? TransactionType.expense;
    bool isDeductible = existing?.isDeductible ?? true;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(existing == null ? 'カテゴリ追加' : 'カテゴリ編集'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: '名称'),
                ),
                if (existing == null)
                  InputDecorator(
                    decoration: const InputDecoration(labelText: '種別'),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<TransactionType>(
                        isExpanded: true,
                        value: type,
                        items: TransactionType.values
                            .map(
                              (t) => DropdownMenuItem(
                                value: t,
                                child: Text(t.displayName),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setLocal(() => type = v);
                        },
                      ),
                    ),
                  ),
                SwitchListTile(
                  title: const Text('所得税控除対象'),
                  value: isDeductible,
                  onChanged: (v) => setLocal(() => isDeductible = v),
                ),
                TextField(
                  controller: rateController,
                  decoration: const InputDecoration(
                    labelText: '按分率（0.0〜1.0）',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('キャンセル'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('保存'),
            ),
          ],
        ),
      ),
    );

    if (ok != true || !context.mounted) return;

    final rate = double.tryParse(rateController.text.trim());
    if (rate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('按分率が不正です')),
      );
      return;
    }

    try {
      if (existing == null) {
        await ref.read(addCategoryProvider).execute(
              AddCategoryInput(
                name: nameController.text,
                type: type,
                isDeductible: isDeductible,
                deductibleRate: rate,
              ),
            );
      } else {
        await ref.read(editCategoryProvider).execute(
              existing.id,
              EditCategoryInput(
                name: nameController.text,
                isDeductible: isDeductible,
                deductibleRate: rate,
              ),
            );
      }
      onMastersChanged();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('保存しました')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('保存できませんでした: $e')),
        );
      }
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Category c,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('削除の確認'),
        content: Text('「${c.name}」を削除しますか？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('削除'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;

    try {
      await ref.read(deleteCategoryProvider).execute(c.id);
      onMastersChanged();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('削除しました')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('削除できませんでした: $e')),
        );
      }
    }
  }
}

class _PaymentMethodTab extends ConsumerWidget {
  const _PaymentMethodTab({required this.onMastersChanged});

  final VoidCallback onMastersChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(paymentSettingsMasterListProvider);

    return listAsync.when(
      data: (list) => Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: FilledButton.icon(
                onPressed: () => _showSettingForm(context, ref, null),
                icon: const Icon(Icons.add),
                label: const Text('追加'),
              ),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('支払手段がありません'))
                : ListView.separated(
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      final s = list[i];
                      return ListTile(
                        title: Text(s.name),
                        subtitle: Text(
                          '${s.type.displayName} / 締日: '
                          '${s.closingDay ?? '—'} / 支払日: ${s.paymentDueDay}日 '
                          '/ オフセット: ${s.paymentDueMonthOffset}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () =>
                                  _showSettingForm(context, ref, s),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () =>
                                  _confirmDeleteSetting(context, ref, s),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('読み込み失敗: $e')),
    );
  }

  PaymentMethodSetting _draftFromFields({
    required String name,
    required PaymentMethod type,
    int? closingDay,
    required int paymentDueDay,
    required int paymentDueMonthOffset,
    String? bankAccountName,
    required bool isActive,
  }) {
    return PaymentMethodSetting(
      name: name.trim(),
      type: type,
      closingDay: type == PaymentMethod.creditCard ? closingDay : null,
      paymentDueDay: paymentDueDay,
      paymentDueMonthOffset: paymentDueMonthOffset,
      bankAccountName: bankAccountName?.trim().isEmpty == true
          ? null
          : bankAccountName?.trim(),
      isActive: isActive,
    );
  }

  Future<void> _showSettingForm(
    BuildContext context,
    WidgetRef ref,
    PaymentMethodSetting? existing,
  ) async {
    final nameController =
        TextEditingController(text: existing?.name ?? '');
    final closingController = TextEditingController(
      text: existing?.closingDay?.toString() ?? '',
    );
    final dueDayController = TextEditingController(
      text: existing?.paymentDueDay.toString() ?? '27',
    );
    final bankController =
        TextEditingController(text: existing?.bankAccountName ?? '');
    PaymentMethod type =
        existing?.type ?? PaymentMethod.bankTransfer;
    int monthOffset = existing?.paymentDueMonthOffset ?? 1;
    bool isActive = existing?.isActive ?? true;
    DateTime previewUseDate = DateTime.now();

    await showDialog<void>(
      context: context,
      builder: (ctx) => Consumer(
        builder: (context, refDialog, _) {
          return StatefulBuilder(
            builder: (ctx, setLocal) {
              int? closingDay;
              if (type == PaymentMethod.creditCard) {
                closingDay = int.tryParse(closingController.text.trim());
              }
              final dueDay = int.tryParse(dueDayController.text.trim()) ?? 1;
              PaymentMethodSetting? draft;
              try {
                draft = _draftFromFields(
                  name: nameController.text.isEmpty ? ' ' : nameController.text,
                  type: type,
                  closingDay: closingDay,
                  paymentDueDay: dueDay,
                  paymentDueMonthOffset: monthOffset,
                  bankAccountName: bankController.text,
                  isActive: isActive,
                );
              } catch (_) {
                draft = null;
              }
              DateTime? preview;
              if (draft != null) {
                try {
                  preview = refDialog
                      .read(settingsMasterPreviewDueDateProvider)
                      .execute(useDate: previewUseDate, setting: draft);
                } catch (_) {
                  preview = null;
                }
              }

              return AlertDialog(
                title: Text(existing == null ? '支払手段追加' : '支払手段編集'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(labelText: '名称'),
                        onChanged: (_) => setLocal(() {}),
                      ),
                      if (existing == null)
                        InputDecorator(
                          decoration: const InputDecoration(labelText: '種別'),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<PaymentMethod>(
                              isExpanded: true,
                              value: type,
                              items: const [
                                PaymentMethod.bankTransfer,
                                PaymentMethod.creditCard,
                              ]
                                  .map(
                                    (m) => DropdownMenuItem(
                                      value: m,
                                      child: Text(m.displayName),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) {
                                  setLocal(() {
                                    type = v;
                                    if (v == PaymentMethod.bankTransfer) {
                                      closingController.clear();
                                    }
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                      if (type == PaymentMethod.creditCard)
                        TextField(
                          controller: closingController,
                          decoration: const InputDecoration(
                            labelText: '締日（1〜31）',
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (_) => setLocal(() {}),
                        ),
                      TextField(
                        controller: dueDayController,
                        decoration: const InputDecoration(
                          labelText: '支払日（1〜31）',
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        onChanged: (_) => setLocal(() {}),
                      ),
                      InputDecorator(
                        decoration: const InputDecoration(
                          labelText: '支払月（0=当月,1=翌月,2=翌々月）',
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<int>(
                            isExpanded: true,
                            value: monthOffset,
                            items: [0, 1, 2]
                                .map(
                                  (o) => DropdownMenuItem(
                                    value: o,
                                    child: Text('$o'),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setLocal(() => monthOffset = v);
                              }
                            },
                          ),
                        ),
                      ),
                      TextField(
                        controller: bankController,
                        decoration: const InputDecoration(
                          labelText: '紐付け口座名（表示用）',
                        ),
                        onChanged: (_) => setLocal(() {}),
                      ),
                      if (existing != null)
                        SwitchListTile(
                          title: const Text('有効'),
                          value: isActive,
                          onChanged: (v) => setLocal(() => isActive = v),
                        ),
                      ListTile(
                        title: const Text('プレビュー用の利用日'),
                        subtitle: Text(
                          '${previewUseDate.year}/${previewUseDate.month}/${previewUseDate.day}',
                        ),
                        trailing: const Icon(Icons.calendar_today),
                        onTap: () async {
                          final d = await showDatePicker(
                            context: ctx,
                            initialDate: previewUseDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (d != null) {
                            setLocal(() => previewUseDate = d);
                          }
                        },
                      ),
                      if (preview != null)
                        Text(
                          '支払予定日プレビュー: '
                          '${preview.year}/${preview.month}/${preview.day}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('キャンセル'),
                  ),
                  FilledButton(
                    onPressed: () async {
                      final name = nameController.text.trim();
                      if (name.isEmpty) return;
                      final cd = type == PaymentMethod.creditCard
                          ? int.tryParse(closingController.text.trim())
                          : null;
                      final pd = int.tryParse(dueDayController.text.trim());
                      if (pd == null) return;
                      if (type == PaymentMethod.creditCard && cd == null) {
                        return;
                      }

                      try {
                        if (existing == null) {
                          await refDialog.read(addPaymentMethodSettingMasterProvider).execute(
                                AddSettingInput(
                                  name: name,
                                  type: type,
                                  closingDay: cd,
                                  paymentDueDay: pd,
                                  paymentDueMonthOffset: monthOffset,
                                  bankAccountName: bankController.text.trim().isEmpty
                                      ? null
                                      : bankController.text.trim(),
                                ),
                              );
                        } else {
                          await refDialog.read(editPaymentMethodSettingMasterProvider).execute(
                                existing.id,
                                EditSettingInput(
                                  name: name,
                                  closingDay: type == PaymentMethod.creditCard
                                      ? cd
                                      : null,
                                  paymentDueDay: pd,
                                  paymentDueMonthOffset: monthOffset,
                                  bankAccountName: bankController.text.trim().isEmpty
                                      ? null
                                      : bankController.text.trim(),
                                  isActive: isActive,
                                ),
                              );
                        }
                        onMastersChanged();
                        if (context.mounted) Navigator.pop(ctx);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('保存しました')),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('保存できませんでした: $e')),
                          );
                        }
                      }
                    },
                    child: const Text('保存'),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _confirmDeleteSetting(
    BuildContext context,
    WidgetRef ref,
    PaymentMethodSetting s,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('削除の確認'),
        content: Text('「${s.name}」を削除しますか？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('削除'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;

    try {
      await ref.read(deletePaymentMethodSettingMasterProvider).execute(s.id);
      onMastersChanged();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('削除しました')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('削除できませんでした: $e')),
        );
      }
    }
  }
}
