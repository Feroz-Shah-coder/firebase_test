import "package:flutter/material.dart";

class CustomButton extends StatelessWidget {
  final String tittle;
  final VoidCallback onTap;
  const CustomButton({super.key, required this.tittle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(color: const Color.fromARGB(255, 5, 147, 52)),
        child: Center(
          child: Text(
            tittle,
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
