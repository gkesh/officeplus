import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../routes.dart';
import '../theme.dart';
import '../models/subscription.dart';

class HomeSubscriptionItem extends StatelessWidget {
  final Subscription subscription;

  const HomeSubscriptionItem({
    super.key,
    required this.subscription
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                '${Routes.productsApi}${subscription.location!.image!}',
                height: 40.0,
                width: 40.0,
              ),
            ),

            const SizedBox(width: 12.0),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subscription.location!.title!,
                  style: const TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w900
                  ),
                ),

                Text(
                  DateFormat.yMd().format(subscription.createdAt!),
                  style: const TextStyle(
                      fontSize: 10.0,
                      fontWeight: FontWeight.w600,
                      color: Colors.blueGrey
                  ),
                ),
              ],
            ),
          ],
        ),

        Icon(
            Icons.chevron_right_rounded,
            color: CustomColors.primary,
            size: 24.0
        ),
      ],
    );
  }

}