import 'package:material_ui/material_ui.dart';

import 'logic_cupcoffe.dart';

class Displaycupcount extends StatefulWidget {
  Displaycupcount({super.key});

  @override
  State<Displaycupcount> createState() => DisplaycupcountState();
}

class DisplaycupcountState extends State<Displaycupcount> {
  void updatestate() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (Cupcoffe.cupsCount != 5) {
      return Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.withAlpha(40),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(75),
              child: Text(
                "${Cupcoffe.cupsCount}",
                style: const TextStyle(
                  fontSize: 75,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
          ),
          const SizedBox(height: 35),
          Text(
            '${Cupcoffe.motivmassage()}',

            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.teal.withAlpha(20),
              borderRadius: BorderRadius.circular(16),
              border: BoxBorder.all(color: Colors.teal, width: 1),
            ),
            child: Padding(
              padding: const EdgeInsets.all(75),
              child: Text(
                "${Cupcoffe.cupsCount}",
                style: const TextStyle(
                  fontSize: 75,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
          ),
          const SizedBox(height: 35),
          Text(
            '${Cupcoffe.motivmassage()}',

            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              color: Colors.teal,
            ),
          ),
        ],
      );
    }
  }
}
