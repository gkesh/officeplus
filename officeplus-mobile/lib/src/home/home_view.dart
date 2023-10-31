import 'package:flutter/material.dart';

// import '../models/invoice.dart';
// import '../models/subscription.dart';
import '../models/user.dart';

class HomeView extends StatefulWidget {
  final User user;

  const HomeView({
    super.key,
    required this.user
  });

  @override
  State<HomeView> createState() => _HomeState();
}

class _HomeState extends State<HomeView> {
  // late List<Subscription>? _subscriptions;
  // late List<Invoice>? _invoices;

  @override
  void initState() {
    super.initState();
    // _subscriptions = [];
    // _invoices = [];
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(),
      )
    );
  }
}