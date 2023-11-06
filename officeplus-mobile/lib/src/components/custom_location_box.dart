import 'package:flutter/material.dart';

import '../models/location.dart';
import '../routes.dart';
import '../theme.dart';

class CustomLocationView extends StatelessWidget {
  final Location location;

  const CustomLocationView({
    super.key,
    required this.location
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade50,
        borderRadius: BorderRadius.circular(24.0),
      ),
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.network(
                '${Routes.productsApi}${location.image!}',
                height: 80.0,
                width: 80.0,
                fit: BoxFit.fill
            ),
          ),

          const SizedBox(
            width: 24.0,
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                location.title!,
                style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w900
                ),
              ),

              Wrap(
                children: [
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.5,
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(
                                location.address!,
                                style: TextStyle(
                                    fontSize: 12.0,
                                    color: Colors.grey.shade600
                                )
                            )
                        )
                      ],
                    ),
                  )
                ],
              ),

              Container(
                margin: const EdgeInsets.only(top: 10.0),
                padding: const EdgeInsets.only(left: 8.0, right:8.0, top: 4.0, bottom: 4.0),
                decoration: BoxDecoration(
                    color: CustomColors.primary,
                    borderRadius: BorderRadius.circular(12.0)
                ),
                child: Text(
                  location.type!.str,
                  style: const TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w700,
                      color: Colors.white
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

}