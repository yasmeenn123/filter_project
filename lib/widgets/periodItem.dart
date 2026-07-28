import 'package:flutter/material.dart';

class Perioditem extends StatelessWidget {
  const Perioditem({super.key, required this.period, required this.isSelected, required this.OnTap});
  final String period;
  final bool isSelected;
  final VoidCallback OnTap;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:OnTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          color:isSelected?
              Colors.purple:
          Colors.grey[400],
        ),
        child: Text(period,  style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
        ),
        ),
      ),
    );
  }
}