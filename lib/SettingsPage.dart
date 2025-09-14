import 'package:flutter/material.dart';


class Sett extends StatefulWidget {
  @override
  _SettState createState() => _SettState();
}

class _SettState extends State<Sett> {
  bool _isDarkMode = false;

  void toggleDarkMode(bool isDarkMode) {
    setState(() {
      _isDarkMode = isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Settings(toggleDarkMode: toggleDarkMode, isDarkMode: _isDarkMode),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Settings extends StatefulWidget {
  final Function(bool) toggleDarkMode;
  final bool isDarkMode;

  Settings({required this.toggleDarkMode, required this.isDarkMode});

  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
        backgroundColor: Colors.black12,
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          SecuritySetting(),
          UserPreference(
            isDarkMode: widget.isDarkMode,
            toggleDarkMode: widget.toggleDarkMode,
          ),
          ManageNoti(),
        ],
      ),
    );
  }
}

class SecuritySetting extends StatefulWidget {

  @override
  _SecuritySettingState createState() => _SecuritySettingState();
}
class _SecuritySettingState extends State<SecuritySetting> with SingleTickerProviderStateMixin{

  bool _isOn1 = false;
  bool _isOn2 = false;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ListTile(
            title: Text(
              'Security Settings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Icon(Icons.security),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.lock_open_rounded),
            title: Text("Change PIN"),
            trailing: Icon(Icons.arrow_forward_ios_sharp)
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.fingerprint),
            title: Text("Fingerprint"),
            trailing: Switch(
              value: _isOn1,
              onChanged: (bool value) {
                setState(() {
                  _isOn1 = value;
                });
              },
            ),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.fingerprint),
            title: Text("Screen Lock"),
            trailing: Switch(
              value: _isOn2,
              onChanged: (bool value) {
                setState(() {
                  _isOn2 = value;
                });
              },
            ),

          ),
        ],
      ),
    );
  }

  //void setState(Null Function() param0) {}
}

class UserPreference extends StatelessWidget {


  final bool isDarkMode;
  final Function(bool) toggleDarkMode;
  String selectedChart = "TradingView";

  UserPreference({required this.isDarkMode, required this.toggleDarkMode});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(height: 5),
          ListTile(
            title: Text("Preference"),
          ),
          ListTile(
            leading: Icon(Icons.color_lens),
            title: Text("Dark Theme"),
            trailing:Switch(
              value: isDarkMode,
              onChanged: (value) {
                toggleDarkMode(value);
              },
            ),
          ),
          ListTile(
            title: Text("Charts"),
            subtitle:Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    title: Text("ChartIQ"),
                    value: "ChartIQ",
                    groupValue: selectedChart,
                    onChanged: (value) {
                      setState(() {
                        selectedChart = value!;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    title: Text("TradingView"),
                    value: "TradingView",
                    groupValue: selectedChart,
                    onChanged: (value) {
                      setState(() {
                        selectedChart = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          )


        ],
      ),
    );
  }

  void setState(Null Function() param0) {}
}

class ManageNoti extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ListTile(
              title: Text('Manage Notification'),
              trailing: Icon(Icons.notifications),
            ),
            Divider(),
            ListTile(
              title: Text("Order"),
              trailing: Icon(Icons.shopping_bag_outlined),
            ),
            ListTile(
              title: Text("Advisory"),
              trailing: Icon(Icons.arrow_forward_ios_rounded),
            )
          ],
        ),
      ),
    );
  }
}
