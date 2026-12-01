import 'package:cupcoffe_count_app/logic_cupcoffe.dart';
import 'package:material_ui/material_ui.dart';

class Buttom extends StatelessWidget {
  const Buttom({
    super.key,
    required this.buttomcolor,
    required this.buttomname,
    required this.buttomhigh,
    required this.buttomwidth,
    required this.buttomid,
    required this.onRefresh,
  });

  final Color buttomcolor;
  final String buttomname;
  final double buttomhigh;
  final double buttomwidth;
  final int buttomid;
  final void Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: buttomhigh,
      width: buttomwidth,
      child: ElevatedButton(
        onPressed: () {
          if (buttomid == 1) {
            Cupcoffe.addcup();
          } else if (buttomid == 2) {
            Cupcoffe.minuscupp();
          } else if (buttomid == 3) {
            Cupcoffe.resetcup();
          }
          onRefresh();
        },
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(buttomcolor),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "$buttomname",
            style: const TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
