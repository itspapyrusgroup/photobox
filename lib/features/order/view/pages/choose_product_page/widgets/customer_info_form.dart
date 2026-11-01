import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/validators.dart';
import 'package:papyrusphotobox/core/widgets/my_text_field.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class CustomerInfoForm extends ConsumerStatefulWidget {
  const CustomerInfoForm({super.key});

  @override
  ConsumerState<CustomerInfoForm> createState() => _CustomerInfoFormState();
}

class _CustomerInfoFormState extends ConsumerState<CustomerInfoForm> {
  final _formKey = GlobalKey<FormState>();
  final _fullnameController = TextEditingController();
  final _whatsappNumberController = TextEditingController();
  final _emailAddressController = TextEditingController();
  final _instagramController = TextEditingController();

  void _saveForm() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (isValid) {
      ref.read(orderViewmodelProvider.notifier).setOrderCustomer(
            name: _fullnameController.text,
            phoneNumber: _whatsappNumberController.text,
            email: _emailAddressController.text,
            instagram: _instagramController.text,
          );
    }
  }

  @override
  void initState() {
    super.initState();

    final customer = ref.read(
      orderViewmodelProvider.select((v) => v.order.customer),
    );
    _fullnameController.text = customer.name;
    _whatsappNumberController.text = customer.phoneNumber;
    _emailAddressController.text = customer.email;
    _instagramController.text = customer.instagram;
  }

  @override
  void dispose() {
    _fullnameController.dispose();
    _whatsappNumberController.dispose();
    _instagramController.dispose();
    _emailAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Customer Information',
          style: TextStyle(
            color: MyColors.mineSharft,
            fontSize: 24.h,
            fontWeight: FontWeight.w500,
          ),
        ),
        Form(
          key: _formKey,
          onChanged: _saveForm,
          child: Column(
            spacing: 15.h,
            mainAxisSize: MainAxisSize.min,
            children: [
              MyTextField(
                controller: _fullnameController,
                label: const Text('Full Name'),
                hintText: 'Full Name',
                keyboardType: TextInputType.name,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: validateName,
              ),
              MyTextField(
                controller: _whatsappNumberController,
                label: const Text('Whatsapp Number'),
                hintText: '+62 888 8888 8888',
                keyboardType: TextInputType.phone,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: validateWhatsAppNumber,
              ),
              MyTextField(
                controller: _emailAddressController,
                label: const Text('Email Address'),
                hintText: 'email_address@email.com',
                keyboardType: TextInputType.emailAddress,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: validateEmail,
              ),
              MyTextField(
                controller: _instagramController,
                label: const Text('Instagram'),
                hintText: '@Instagram',
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
