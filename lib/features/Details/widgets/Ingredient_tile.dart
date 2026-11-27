
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class IngredientTile extends StatefulWidget {
  const IngredientTile({
    super.key,
    required this.ingredient,
  });

  final String ingredient;

  @override
  State<IngredientTile> createState() => _IngredientTileState();
}

class _IngredientTileState extends State<IngredientTile> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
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
              decoration: BoxDecoration(
                color: const Color(0xffFAF9F7),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Transform.scale(
                  scale: 1.2,
                  child: Checkbox(
                    value: isChecked,
                    activeColor: Colors.red,
                    checkColor: Colors.white,
                    side: const BorderSide(
                      color: Color(0xffE5E2DE),
                      width: 1.8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    onChanged: (value) {
                      setState(() {
                        isChecked = value ?? false;
                      });
                    },
                  ),
                ),
              ),
            ),

            title: Text(
              widget.ingredient,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Color(0xff222222),
              ),
            ),

            onTap: () {
              setState(() {
                isChecked = !isChecked;
              });
            },
          ),
        ),

        const Divider(
          height: 1,
          thickness: 1,
          color: Color(0xffEEEAE5),
          indent: 58,
          endIndent: 5,
        ),

        const Gap(1),
      ],
    );
  }
}
