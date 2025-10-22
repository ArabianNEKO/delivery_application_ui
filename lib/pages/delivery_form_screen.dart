import 'package:flutter/material.dart';
import 'confirmation_screen.dart'; // <--- เพิ่ม import สำหรับหน้าใหม่

// MyApp สำหรับการรันแอปเพื่อดูตัวอย่าง
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Delivery UI',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        // ใช้สีม่วงหลักจากในภาพ
        primaryColor: const Color(0xFF4A25E1),
        fontFamily: 'Inter',
      ),
      home: const DeliveryFormScreen(), // เริ่มต้นที่หน้าฟอร์ม
      debugShowCheckedModeBanner: false,
    );
  }
}

// หน้าจอหลัก (Dashboard 23)
class DeliveryFormScreen extends StatefulWidget {
  const DeliveryFormScreen({super.key});

  @override
  State<DeliveryFormScreen> createState() => _DeliveryFormScreenState();
}

class _DeliveryFormScreenState extends State<DeliveryFormScreen> {
  // สถานะของ Checkbox
  bool _isToday = false;
  bool _isAnytime = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            // ย้อนกลับ
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Delivery',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section: Location
              _buildSectionTitle('Location'),
              const SizedBox(height: 16),
              _buildLocationTextField('From', 'Enter Pick up location'),
              const SizedBox(height: 16),
              _buildLocationTextField('To', 'Enter Destination'),
              const SizedBox(height: 24),

              // Section: Receiver
              _buildSectionTitle('Receiver'),
              const SizedBox(height: 16),
              _buildTextField(label: 'Receiver\'s Name', hint: 'Enter name'),
              const SizedBox(height: 16),
              _buildTextField(
                label: 'Receiver\'s Phone Number',
                hint: 'Phone Number',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              // Section: Alternative Number
              _buildSectionTitle('Alternative Number (Optional)'),
              const SizedBox(height: 16),
              _buildTextField(
                label: 'Phone Number',
                hint: 'Phone Number',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              // Section: Date & Time
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(label: 'Date', hint: '10-05-2025'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(label: 'Time', hint: '12:00'),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Section: Checkboxes
              Row(
                children: [
                  _buildCheckboxRow(
                    title: 'Today?',
                    value: _isToday,
                    onChanged: (val) {
                      setState(() {
                        _isToday = val ?? false;
                      });
                    },
                  ),
                  const SizedBox(width: 24),
                  _buildCheckboxRow(
                    title: 'Anytime?',
                    value: _isAnytime,
                    onChanged: (val) {
                      setState(() {
                        _isAnytime = val ?? false;
                      });
                    },
                  ),
                ],
              ), // <--- *** แก้ไข: เพิ่มวงเล็บปิด ) ตรงนี้ ***

              // --- ปุ่ม "ต่อไป" ---
              const SizedBox(height: 32), // เพิ่มระยะห่าง
              // ทำให้ปุ่มเต็มความกว้าง
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: เพิ่ม logic การ validate form
                    // นำทางไปยังหน้า Confirmation (Dashboard 26)
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ConfirmationScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF4A25E1), // ใช้สีม่วงหลัก
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'ต่อไป', // 'Next' in Thai
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Widget สำหรับสร้างหัวข้อ Section
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  // Helper Widget สำหรับสร้าง Text Field ทั่วไป
  Widget _buildTextField({
    required String label,
    required String hint,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }

  // Helper Widget สำหรับสร้าง Text Field ที่มี Icon (Location)
  Widget _buildLocationTextField(String label, String hint) {
    // ใช้สีม่วงหลัก
    const Color primaryColor = Color(0xFF4A25E1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            suffixIcon: Container(
              margin: const EdgeInsets.all(6),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1), // สีม่วงอ่อน
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.location_on,
                color: primaryColor, // สีม่วงเข้ม
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Helper Widget สำหรับสร้าง Checkbox พร้อมข้อความ
  Widget _buildCheckboxRow({
    required String title,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    // ใช้สีม่วงหลัก
    const Color primaryColor = Color(0xFF4A25E1);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: primaryColor, // สีม่วง
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            side: const BorderSide(color: Colors.grey, width: 2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }
}

