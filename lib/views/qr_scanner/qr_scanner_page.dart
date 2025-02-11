import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sabeel/views/auth/auth_page.dart';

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

  // This method is called when data is scanned.
  // If data == "hello", navigate to HelloScreen.
  // Otherwise, show a bottom sheet with the scanned data.
  Future<void> _processScannedData(String? data) async {
    if (data == null) return;

    // Stop the scanner so it doesn't keep firing
    scannerController.stop();

    // Check if data is "hello"
    if (data == "hello") {
      // Navigate to another widget or screen
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>  LoginScreen(),
          ),
        );
      }
    } else {
      // Show a "toast" that the QR code is invalid, then go back
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid QR code!'),
          ),
        );

        // Pop back to the previous screen
        Navigator.pop(context);
      }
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
    // If camera permission is not granted, show a message
    if (!hasPermission) {
      return Scaffold(
        appBar: AppBar(title: const Text('QR Scanner')),
        body: const Center(
          child: Text('Camera permission not granted.'),
        ),
      );
    }

    // Otherwise, show the scanner interface
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading : IconButton(
          icon: const Icon(Icons.arrow_back , color: Colors.black),
          onPressed: (){

          },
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
          // Camera preview
          MobileScanner(
            controller: scannerController,
            // This fires every time a QR code is detected
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              for (final barcode in barcodes) {
                final String? rawValue = barcode.rawValue;
                // Process the scanned data
                _processScannedData(rawValue);
              }
            },
          ),


        ],
      ),
    );
  }
}


