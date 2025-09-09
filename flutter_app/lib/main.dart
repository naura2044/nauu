import 'package:flutter/material.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Screen',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'SF Pro Display',
      ),
      home: ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 15),
            // User Profile Section
            Container(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 4),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color.fromRGBO(255, 145, 205, 1),
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Naura Aliatul J',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'jamilahnaura@gmail.com',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.grey.shade400,
                    size: 24,
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            // About Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'About',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
            SizedBox(height: 16),
            // Menu Items
            _buildMenuItem(
              icon: Icons.description_outlined,
              iconColor: Colors.orange.shade400,
              title: 'Terms of Use',
            ),
            _buildMenuItem(
              icon: Icons.privacy_tip_outlined,
              iconColor: Colors.cyan.shade400,
              title: 'Privacy Policy',
            ),
            _buildMenuItem(
              icon: Icons.star_outline,
              iconColor: Colors.green.shade400,
              title: 'Upgrade to Plus',
            ),
            _buildMenuItem(
              icon: Icons.palette_outlined,
              iconColor: Colors.orange.shade400,
              title: 'Theme Mode',
              trailing: 'System',
            ),
            _buildMenuItem(
              icon: Icons.language_outlined,
              iconColor: Colors.cyan.shade400,
              title: 'App Language',
              trailing: 'English',
            ),
            _buildMenuItem(
              icon: Icons.notifications_outlined,
              iconColor: Colors.orange.shade400,
              title: 'Notifications & Sounds',
            ),
            SizedBox(height: 10),
            _buildMenuItem(
              icon: Icons.logout,
              iconColor: Colors.red.shade600,
              title: 'Log out',
              titleColor: Colors.red.shade600,
              showArrow: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? trailing,
    Color? titleColor,
    bool showArrow = true,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 3),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 4),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: titleColor ?? Colors.black,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailing != null) ...[
              Text(
                trailing,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade500,
                ),
              ),
              SizedBox(width: 8),
            ],
            if (showArrow)
              Icon(
                Icons.chevron_right,
                color: Colors.grey.shade400,
                size: 24,
              ),
          ],
        ),
        onTap: () {
          // Handle tap
          print('Tapped on $title');
        },
      ),
    );
  }
}