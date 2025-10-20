import 'package:e_commerce_font_end/logical/Auth_service.dart';
import 'package:e_commerce_font_end/ui/OrderHistory.dart';
import 'package:e_commerce_font_end/ui/connct.dart';
import 'package:e_commerce_font_end/ui/privecy.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);
    final userName = "John Doe";
    final userEmail = "john.doe@example.com";
    final userAvatar =
        "https://images.unsplash.com/photo-1502685104226-ee32379fefbe"; // sample avatar

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(userAvatar),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          userEmail,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton(
                          onPressed: () {},
                          child: const Text("Edit Profile"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Account options
            _buildSectionTitle("Account"),
            _buildProfileOption(
              icon: Icons.shopping_bag_outlined,
              title: "My Orders",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=> Orderhistory()));
              },
            ),
            _buildProfileOption(
              icon: Icons.favorite_outline,
              title: "Wishlist",
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.location_on_outlined,
              title: "Shipping Addresses",
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.payment_outlined,
              title: "Payment Methods",
              onTap: () {},
            ),

            const SizedBox(height: 20),
            _buildSectionTitle("Settings"),
            _buildProfileOption(
              icon: Icons.notifications_none,
              title: "Notifications",
              onTap: () {},
            ),
            _buildProfileOption(
              icon: Icons.lock_outline,
              title: "Privacy & Security",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=> PrivacySecurityPage()));
              },
            ),

           
            _buildProfileOption(
              icon: Icons.info_outline,
              title: "About Us",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=> SupportPage()));
              },
            ),

            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () async {
                await auth.logout();
                Navigator.of(context).pushReplacementNamed('/login');
              },
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
               
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8.0),
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, bottom: 6),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
      ),
    );
  }
}