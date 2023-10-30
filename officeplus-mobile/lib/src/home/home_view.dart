import 'package:flutter/material.dart';

import '../models/invoice.dart';
import '../models/subscription.dart';
import '../models/user.dart';

class HomeView extends StatefulWidget {
  final User user;
  final List<Subscription>? subscriptions;
  final List<Invoice>? invoices;

  const HomeView({
    super.key,
    required this.user,
    required this.subscriptions,
    required this.invoices
  });

  @override
  State<HomeView> createState() => _HomeState();
}

class _HomeState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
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