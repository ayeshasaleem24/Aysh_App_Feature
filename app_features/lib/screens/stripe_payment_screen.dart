import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class StripePaymentScreen extends StatefulWidget {
  const StripePaymentScreen({super.key});

  @override
  State<StripePaymentScreen> createState() => _StripePaymentScreenState();
}

class _StripePaymentScreenState extends State<StripePaymentScreen> {
  @override
  void initState() {
    super.initState();

    // Stripe key
    Stripe.publishableKey =
        "pk_test_51TB8lRJtoR3JEkZ3eSD9j5D91GSMAuwWnppgm9D0oIXViQdt38aTwAK3nta82m74cIhD72enl7p6raXa4yNy7ysT00EQp9nYNt";
  }

  Future<void> makePayment() async {
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          merchantDisplayName: 'Demo Store',
          paymentIntentClientSecret: 'test_secret_key',
        ),
      );

      await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      print("Payment error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stripe Payment"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: makePayment,
          child: const Text("Pay with Stripe"),
        ),
      ),
    );
  }
}
