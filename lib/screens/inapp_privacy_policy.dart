import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF8C00),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6B00),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Privacy Policy',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle('Privacy Policy – Orange Fruit'),
            const SizedBox(height: 12),
            _buildBody(
              'Orange Fruit is a mobile application designed to provide information about different types of oranges, including their characteristics, seasons, regions of origin, and health benefits. The application does not require user registration and does not collect, store, or process any personal information.',
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('Information Collection and Use'),
            _buildBody('The application does not collect any personal or sensitive user data.'),
            const SizedBox(height: 8),
            _buildBullet('No sign-in or sign-up is required'),
            _buildBullet('No personal information is requested'),
            _buildBullet('No location data is collected'),
            _buildBullet('No contact, device, or usage data is collected'),
            const SizedBox(height: 20),
            _buildSectionTitle('Data Usage'),
            _buildBody('The application is used solely to display informational content, including:'),
            const SizedBox(height: 8),
            _buildBullet('Types of oranges'),
            _buildBullet('Characteristics and descriptions'),
            _buildBullet('Growing seasons'),
            _buildBullet('Regions where oranges are cultivated'),
            _buildBullet('Health and nutritional benefits'),
            const SizedBox(height: 20),
            _buildSectionTitle('Data Storage'),
            _buildBullet('The application does not store any user data locally or on remote servers'),
            _buildBullet('No online or offline databases containing personal information are used'),
            const SizedBox(height: 20),
            _buildSectionTitle('Third-Party Services'),
            _buildBullet('The application does not use third-party services such as analytics, advertisements, tracking tools, or cloud services'),
            _buildBullet('No Firebase or Google Analytics services are integrated'),
            const SizedBox(height: 20),
            _buildSectionTitle("Children's Privacy"),
            _buildBullet('The application is safe for users of all ages'),
            _buildBullet('No personal information is knowingly collected from children'),
            const SizedBox(height: 20),
            _buildSectionTitle('Data Security'),
            _buildBody(
              'Since the application does not collect or store any user data, there is no risk of personal data exposure, misuse, or unauthorized access.',
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('Contact Information'),
            _buildBody(
              'If you have any questions or concerns regarding this Privacy Policy, please contact:',
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.email, color: Colors.black, size: 18),
                const SizedBox(width: 8),
                Text(
                  'raheemsheikh035@gmail.com',
                  style: GoogleFonts.openSans(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _buildBody(String text) {
    return Text(
      text,
      style: GoogleFonts.openSans(
        fontSize: 14,
        color: Colors.black,
        height: 1.6,
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, left: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.openSans(
                fontSize: 14,
                color: Colors.black,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}