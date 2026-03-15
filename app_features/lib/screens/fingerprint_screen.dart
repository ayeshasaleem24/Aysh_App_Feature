import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class FingerprintScreen extends StatelessWidget {
  final LocalAuthentication auth = LocalAuthentication();

  Future authenticate(BuildContext context) async {
    bool authenticated = await auth.authenticate(
      localizedReason: "Scan fingerprint to continue",
      options: AuthenticationOptions(biometricOnly: true),
    );

    if (authenticated) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Authentication Successful")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Authentication Failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fingerprint Scan")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => authenticate(context),
          child: Text("Authenticate"),
        ),
      ),
    );
  }
}
