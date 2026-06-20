import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodel/phone_auth_viewmodel.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

import 'otp_screen.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<PhoneAuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Phone Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: phoneController,
              hintText: "+91XXXXXXXXXX",
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 20),

            CustomButton(
              title: "Send OTP",
              loading: vm.loading,
              onPressed: () async {
                bool success = await vm.sendOTP(phoneController.text.trim());

                if (!mounted) return;

                if (success) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OTPScreen()),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
