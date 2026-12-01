import 'package:cupcoffe_count_app/displaycupcount.dart';
import 'package:material_ui/material_ui.dart';

import 'buttom.dart';

class Screen extends StatelessWidget {
  Screen({super.key});

  final GlobalKey<DisplaycupcountState> displayKey =
      GlobalKey<DisplaycupcountState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        title: Text("Daily Drink Coffe", style: TextStyle(fontSize: 30)),
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),

            child: Container(
              height: 100,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.teal.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.teal.withValues(alpha: 0.4),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      //mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily Hydration Goal',
                          style: TextStyle(
                            color: Colors.teal,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Target: 5 Cups per day',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(Icons.local_cafe, color: Colors.teal, size: 32),
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 35),
                    Text(
                      'Cups Consumed',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 35),
                    Displaycupcount(key: displayKey),
                    SizedBox(height: 35),
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Buttom(
                                buttomid: 1,
                                buttomname: "+cup",
                                buttomcolor: Colors.teal,
                                buttomhigh: 60,
                                buttomwidth: 150,
                                onRefresh: () {
                                  displayKey.currentState?.updatestate();
                                },
                              ),
                              Buttom(
                                buttomid: 2,
                                buttomname: "-cup",
                                buttomcolor: Colors.red,
                                buttomhigh: 60,
                                buttomwidth: 150,
                                onRefresh: () {
                                  displayKey.currentState?.updatestate();
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 30),
                          Buttom(
                            buttomid: 3,
                            buttomname: "Reset",
                            buttomcolor: Colors.amber,
                            buttomhigh: 60,
                            buttomwidth: 350,
                            onRefresh: () {
                              displayKey.currentState?.updatestate();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
