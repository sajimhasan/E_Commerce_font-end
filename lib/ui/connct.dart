import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({Key? key}) : super(key: key);

  // Company details
  final String companyName = "ShopEase Ltd.";
  final String companyEmail = "support@shopease.com";
  final String companyPhone = "+1 555 123 4567";
  final String companyAddress = "123 Market Street, San Francisco, CA";
  final String companyWebsite = "https://www.shopease.com";

  // Launch URL helper
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw "Could not launch $url";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Support"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Contact Us",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Company Name
            ListTile(
              leading: const Icon(Icons.business, color: Colors.blue),
              title: Text(companyName),
            ),

            // Email
            ListTile(
              leading: const Icon(Icons.email, color: Colors.redAccent),
              title: Text(companyEmail),
              onTap: () => _launchUrl("mailto:$companyEmail"),
            ),

            // Phone
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: Text(companyPhone),
              onTap: () => _launchUrl("tel:$companyPhone"),
            ),

            // Address
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.purple),
              title: Text(companyAddress),
              onTap: () => _launchUrl(
                "https://www.google.com/maps/search/?api=1&query=$companyAddress",
              ),
            ),

            // Website
            ListTile(
              leading: const Icon(Icons.public, color: Colors.orange),
              title: Text(companyWebsite),
              onTap: () => _launchUrl(companyWebsite),
            ),

            const SizedBox(height: 30),
            Center(
              child: Text(
                "We’re here to help you 24/7!",
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}