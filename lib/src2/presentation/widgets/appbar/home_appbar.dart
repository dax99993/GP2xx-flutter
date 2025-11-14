
import 'package:flutter/material.dart';
import 'package:gp2xx/src2/presentation/widgets/appbar/appbar.dart';

class HomePageBar extends StatelessWidget implements PreferredSizeWidget {
  const HomePageBar({super.key});

  @override
  Widget build(BuildContext context) {
    return MyAppBar(
      title: "Home Page",
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/editpage');
            // Navigator.pushReplacementNamed(context, '/editpage');
          },
          child: Text("Skip")
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}