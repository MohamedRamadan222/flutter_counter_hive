import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int num = 0;

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('islamics1');
    final get = box.getAt(0);
    num = get;
    return Scaffold(
      body: Column(
        children: [
          Text('سبحان الله'),
          TextButton(
            onPressed: () async {
              setState(() {
                num++;
              });
              await box.putAt(0, num);
            },
            child: Text('$get'),
          ),
          TextButton(onPressed: () {}, child: Text('reset')),
        ],
      ),
    );
  }
}
