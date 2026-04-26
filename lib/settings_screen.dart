import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool isMetric = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Setting"),
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // 👤 Profile
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage("assets/profile.png"), // غيرها
              ),
              SizedBox(width: 12),
              Text(
                "Alex Johnson",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          SizedBox(height: 20),

          // 📌 Preferences
          Text(
            "PREFERENCES",
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.language, color: Colors.green),
                  title: Text("Language"),
                  trailing: Text("English(US)"),
                ),

                SwitchListTile(
                  secondary: Icon(Icons.dark_mode, color: Colors.amber),
                  title: Text("Dark Mode"),
                  value: darkMode,
                  onChanged: (val) {
                    setState(() {
                      darkMode = val;
                    });
                  },
                ),

                ListTile(
                  leading: Icon(Icons.straighten),
                  title: Text("Units"),
                  trailing: ToggleButtons(
                    isSelected: [isMetric, !isMetric],
                    onPressed: (index) {
                      setState(() {
                        isMetric = index == 0;
                      });
                    },
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("Metric"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text("Imperial"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // 👤 ACCOUNT
          Text(
            "ACCOUNT",
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Edit Profile"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
                Divider(height: 0),
                ListTile(
                  leading: Icon(Icons.notifications),
                  title: Text("Notifications"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ],
            ),
          ),

          SizedBox(height: 30),

          // 🚪 Logout
          Container(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.logout, color: Colors.red),
              label: Text(
                "Log out",
                style: TextStyle(color: Colors.red),
              ),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    );
  }
}