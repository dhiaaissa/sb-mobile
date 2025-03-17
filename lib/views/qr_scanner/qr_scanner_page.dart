import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sabeel/data/local/shared_preferences.dart';
import 'package:sabeel/data/remote/Status.dart';
import 'package:sabeel/utils/toast_utils.dart';
import 'package:sabeel/view_models/code_pin/code_pin_view_model.dart';
import 'package:sabeel/views/auth/auth_page.dart';

import '../../shared_widget/alert_dialog.dart';

class QRScanner extends StatefulWidget {
  const QRScanner({Key? key}) : super(key: key);

  @override
  State<QRScanner> createState() => _QRScannerState();
}

class _QRScannerState extends State<QRScanner> {
  bool hasPermission = false;
  bool isFlashOn = false;
  late MobileScannerController scannerController;

  @override
  void initState() {
    super.initState();
    scannerController = MobileScannerController();
    _checkPermission();
  }

  @override
  void dispose() {
    scannerController.dispose();
    super.dispose();
  }

  Future<void> _checkPermission() async {
    final status = await Permission.camera.request();
    setState(() {
      hasPermission = status.isGranted;
    });
  }

  Future<void> _processScannedData(String? data) async {
    if (data == null || data.isEmpty) return;

    scannerController.stop(); // Stop scanning after detecting a QR code

    final viewModel = Provider.of<CodePinViewModel>(context, listen: false);

    ToastUtils.showToast(
      context: context,
      message: "🔄 Verifying QR Code...",
      status: "info",
    );

    try {
      await viewModel.verifyPincode(data);
      debugPrint(" data qr code : $data");
      if (viewModel.response.status == Status.completed) {
        ToastUtils.showToast(
          context: context,
          message: "تم التحقق من رمز الاستجابة سجل روحك",
          status: "success",
        );


        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        });
      } else {
        GlobalPreferences().saveIsQrScanned(false);
        showAdaptiveDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialogWithMultipleButtons(
              alertName: "",
              alertDescription: "رمز الاستجابة السريعة غير صالح",
              leftButton: "حاول مرة أخرى ",
              isPositiveResponse: false,
              onTapLeftButton: () {
                Navigator.pop(context,true);
                scannerController.start();
              },
              buttonNumber: 1,
            );
          },
        );
      }
    } catch (e) {


    }
  }

  Future<void> _toggleFlash() async {
    setState(() {
      isFlashOn = !isFlashOn;
    });
    await scannerController.toggleTorch();
  }

  @override
  Widget build(BuildContext context) {
    if (!hasPermission) {
      return Scaffold(
        appBar: AppBar(title: const Text('QR Scanner')),
        body: const Center(
          child: Text('Camera permission not granted.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(isFlashOn ? Icons.flash_on : Icons.flash_off),
            onPressed: _toggleFlash,
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: scannerController,
            onDetect: (capture) {
              for (final barcode in capture.barcodes) {
                _processScannedData(barcode.rawValue);
              }
            },
          ),
        ],
      ),
    );
  }
}
