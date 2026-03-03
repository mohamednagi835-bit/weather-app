import 'package:flutter/material.dart';

class NoWeather extends StatelessWidget {
  const NoWeather({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('There is no weather', style: TextStyle(fontSize: 32)),
          const Text('Start searching now ⌕', style: TextStyle(fontSize: 32)),
        ],
      ),
    );
  }
}
