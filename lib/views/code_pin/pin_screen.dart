import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/data/remote/ApiResponse.dart';
import 'package:sabeel/utils/toast_utils.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';

import '../../data/remote/Status.dart';

class PinCodeScreen extends StatefulWidget {
  @override
  _PinCodeScreenState createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  bool isChecked = false;

  void _onPinChanged(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
    }
  }

  Widget _buildPinField(int index) {
    return SizedBox(
      width: 50,
      height: 50,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          filled: true,
          fillColor: neutral100,
          counterText: "",
          contentPadding: const EdgeInsets.all(10),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.black45),
          ),
        ),
        onChanged: (value) => _onPinChanged(index, value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CodePinViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.onboarding);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              "كود التأكيد",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "اكتب الكود PIN متاعك",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                6,
                    (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: _buildPinField(index),
                ),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  _verifyPinCode(context);
                },
                child: viewModel.response.status == Status.loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                  "confirm",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            _buildApiResponse(viewModel),
          ],
        ),
      ),
    );
  }


  void _verifyPinCode(BuildContext context) async {
    final viewModel = Provider.of<CodePinViewModel>(context, listen: false);
    String pinCode = _controllers.map((controller) => controller.text).join();

    if (pinCode.length == 6) {
      setState(() {}); // Ensure the UI is refreshed before the request starts

      try {
        await viewModel.verifyPincode(pinCode); // Start API call
      } finally {
        setState(() {}); // Ensure UI updates after API completes
      }
    } else {
      ToastUtils.showToast(
        context: context,
        message: "Please enter a 6-digit PIN",
        status: "failure",
      );
    }
  }



  Widget _buildApiResponse(CodePinViewModel viewModel) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      switch (viewModel.response.status) {
        case Status.completed:
          debugPrint("✅ Success: ${viewModel.response.data}");

          // Show success toast after the frame has built
          ToastUtils.showToast(
            context: context,
            message: "Succes",
            status: "success",
          );

          Future.delayed(const Duration(seconds: 2), () {
            Navigator.pushNamed(context, AppRouter.login);
          });
          break;

        case Status.error:
          debugPrint("⚠ UI Error: ${viewModel.response.message}");

          // Show error toast after the frame has built
          ToastUtils.showToast(
            context: context,
            message:"wrong pin code",
            status: "failure",
          );
          break;

        default:
          break;
      }
    });

    return const SizedBox();
  }


}
