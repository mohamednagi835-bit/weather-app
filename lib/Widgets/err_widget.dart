import 'package:flutter/widgets.dart';

class ErrWidget extends StatelessWidget {
  final String? errMessage;
  const ErrWidget({super.key, required this.errMessage});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/error--v1.jpg'),
          Text(errMessage!, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
