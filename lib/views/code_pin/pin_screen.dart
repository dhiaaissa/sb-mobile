import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/consts/colors.dart';
import 'package:sabeel/routes/route_manager.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/utils/toast_utils.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';

class PinCodeScreen extends StatefulWidget {
  const PinCodeScreen({Key? key}) : super(key: key);

  @override
  _PinCodeScreenState createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
  final List<FocusNode> _focusNodes =
  List.generate(6, (index) => FocusNode());
  final List<TextEditingController> _controllers =
  List.generate(6, (index) => TextEditingController());

  bool _actionHandled = false;

  @override
  void dispose() {
    for (var node in _focusNodes) {
      node.dispose();
    }
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onPinChanged(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
    }
  }

  Widget _buildPinField(int index, double fieldSize) {
    return SizedBox(
      width: fieldSize,
      height: fieldSize,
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

  void _verifyPinCode(BuildContext context) async {
    final viewModel = Provider.of<CodePinViewModel>(context, listen: false);
    String pinCode =
    _controllers.map((controller) => controller.text.trim()).join();

    if (pinCode.length == 6) {
      // Clear any previous action flags
      _actionHandled = false;
      try {
        await viewModel.verifyPincode(pinCode);
      } catch (e) {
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
      if (!_actionHandled) {
        if (viewModel.response.status == Status.completed) {
          debugPrint(" Success: ${viewModel.response.data}");
          ToastUtils.showToast(
            context: context,
            message: "Success",
            status: "success",
          );
          _actionHandled = true;
          Future.delayed(const Duration(seconds: 2), () {
            Navigator.pushNamed(context, AppRouter.login);
          });
        } else if (viewModel.response.status == Status.error) {
          debugPrint(" UI Error: ${viewModel.response.message}");
          ToastUtils.showToast(
            context: context,
            message: "Wrong PIN code",
            status: "failure",
          );
          _actionHandled = true;
        }
      }
    });

    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CodePinViewModel>(context);
    final mediaQuery = MediaQuery.of(context);
    // Use a percentage of the screen width for each pin field
    final fieldSize = mediaQuery.size.width * 0.12;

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
      body: SingleChildScrollView(
        child: Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: mediaQuery.size.height * 0.05),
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
                    child: _buildPinField(index, fieldSize),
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
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Text(
                    "Confirm",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildApiResponse(viewModel),
            ],
          ),
        ),
      ),
    );
  }
}
