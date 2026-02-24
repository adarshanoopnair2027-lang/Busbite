import 'package:flutter/material.dart';
import 'vendor_dashboard.dart';

class VendorRegisterStep2 extends StatelessWidget {
  const VendorRegisterStep2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading:
            IconButton(onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.black)),
        title: const Text("Location & Facility",
            style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _field("Exact Location / Address"),
            _field("Nearby KSRTC Station"),
            const SizedBox(height: 16),
            _uploadBox("Front View / Signage"),
            _uploadBox("Kitchen Area"),
            _uploadBox("Packaging / Dining Area"),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE16C8E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                             VendorDashboard()),
                    (route) => false,
                  );
                },
                child: const Text("Submit Registration"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _field(String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  static Widget _uploadBox(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Text(title),
          const SizedBox(height: 10),
          const Icon(Icons.cloud_upload, size: 30),
          const SizedBox(height: 6),
          const Text("Tap to upload"),
        ],
      ),
    );
  }
}