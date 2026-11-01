import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/widgets/my_text_field.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class VoucherUseByCode extends ConsumerStatefulWidget {
  const VoucherUseByCode({
    super.key,
    this.onVoucherFound,
  });

  final void Function(PromotionModel voucher)? onVoucherFound;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _VoucherUseByCodeState();
}

class _VoucherUseByCodeState extends ConsumerState<VoucherUseByCode> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    final code = _controller.text.trim();

    if (code.isEmpty) return;

    final res = await ref
        .read(voucherCodeApplicationProvider.notifier)
        .applyVoucher(code.toUpperCase());

    res.fold((l) => null, (voucher) {
      if (voucher.status.trim().toUpperCase() == 'ACTIVE') {
        widget.onVoucherFound?.call(voucher);
        _controller.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final (isLoading, error) = ref.watch(voucherCodeApplicationProvider
        .select((state) => (state.isLoading, state.error)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Voucher Code',
          style: TextStyle(
            color: const Color(0xFF5F5F5F),
            fontSize: 18.h,
            fontWeight: FontWeight.w400,
          ),
        ),
        Row(
          spacing: 15.h,
          children: [
            Expanded(
              child: MyTextField(
                controller: _controller,
                hintText: 'Enter your voucher code',
                textCapitalization: TextCapitalization.characters,
              ),
            ),
            ThemedButton.primary(
              onPressed: isLoading ? null : _apply,
              title: isLoading ? 'APPLYING...' : 'APPLY',
              overrideEnabledBackgroundColor: MyColors.lightWisteria,
            ),
          ],
        ),
        if (error != null)
          Center(
            child: Text(
              error is Failure
                  ? switch (error) {
                      AppFailure() => '${error.message}.',
                      ParsingFailure() => '[ParsingFailure] ${error.message}',
                      NetworkFailure() => '[NetworkFailure] ${error.message}',
                      ServerFailure() => '[ServerFailure] ${error.message}',
                    }
                  : error.toString(),
              style: TextStyle(
                color: const Color(0xFF5F5F5F),
                fontSize: 18.h,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
      ],
    );
  }
}
