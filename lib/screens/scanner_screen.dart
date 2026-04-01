import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatefulWidget {
  @override
  _ScannerScreenState createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  String result = "Scan a barcode";

  void checkBarcode(String code) {
    int lastDigit = int.tryParse(code[code.length - 1]) ?? 0;

    if (lastDigit % 2 == 0) {
      setState(() {
        result = "✅ Valid Barcode";
      });
    } else {
      setState(() {
        result = "❌ Invalid Barcode";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Barcode Scanner")),
      body: Column(
        children: [
          Expanded(
            flex: 4,
            child: MobileScanner(
              onDetect: (capture) {
                final List<Barcode> barcodes = capture.barcodes;

                for (final barcode in barcodes) {
                  final String? code = barcode.rawValue;

                  if (code != null) {
                    checkBarcode(code);
                    break;
                  }
                }
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text(result, style: TextStyle(fontSize: 20)),
            ),
          ),
        ],
      ),
    );
  }
}