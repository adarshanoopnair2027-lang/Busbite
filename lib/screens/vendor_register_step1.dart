import 'package:flutter/material.dart';
import 'vendor_register_step2.dart';

class VendorRegisterStep1 extends StatelessWidget {
  const VendorRegisterStep1({super.key});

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
        title: const Text("Register Your Restaurant",
            style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _field("Restaurant / Vendor Name"),
            _field("Owner's Full Name"),
            _field("Vendor Email ID"),
            _field("Mobile Number"),
            _field("Password"),
            _field("Confirm Password"),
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                             VendorRegisterStep2()),
                  );
                },
                child: const Text("Next – Location & Photos"),
              ),
            )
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
}