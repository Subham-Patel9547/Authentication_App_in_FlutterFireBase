import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodel/phone_auth_viewmodel.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

import '../home/home_screen.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<PhoneAuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: otpController,
              hintText: "Enter OTP",
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            CustomButton(
              title: "Verify OTP",
              loading: vm.loading,
              onPressed: () async {
                bool success = await vm.verifyOTP(otpController.text.trim());

                if (!mounted) return;

                if (success) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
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
