import 'package:flutter/material.dart';
import 'package:welcome_screen/dashboard_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _isToggled = false;
  DateTime? _lastBackPressed;

  void _onStartPressed() {
    if (_isToggled) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please toggle the switch to continue!',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
    }
  }

  Future<bool> _onWillPop() async {
    final now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Press back again to exit',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          leading: Container(),
          centerTitle: true,
          title: Text(
            'Welcome',
            style: theme.textTheme.headlineMedium,
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _isToggled ? 'Let’s get started' : 'Build your perfect plate',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                SwitchListTile(
                  activeColor: Colors.green,
                  title: Text(
                    'Start App',
                    style: theme.textTheme.titleMedium,
                  ),
                  value: _isToggled,
                  onChanged: (value) {
                    setState(() => _isToggled = value);
                  },
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _onStartPressed,
                  child: Text(
                    'Start',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
