
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class StepTile extends StatelessWidget {
  const StepTile({
    super.key,
    required this.number,
    required this.step,
  });

  final int number;
  final String step;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
            minLeadingWidth: 48,

            leading: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: Color(0xffFAF9F7),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$number',
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            title: Text(
              step,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xff222222),
              ),
            ),
          ),
        ),

        const Divider(
          height: 1,
          thickness: 1,
          color: Color(0xffEEEAE5),
          indent: 58,
          endIndent: 5,
        ),

        const Gap(2),
      ],
    );
  }
}
