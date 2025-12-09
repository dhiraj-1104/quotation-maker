import 'package:flutter/cupertino.dart';
import 'package:quotation_maker/utils/widgets/custom_banner.dart';

void showCustomBanner(BuildContext context, String msg) {
  OverlayState overlay = Overlay.of(context);
  late OverlayEntry overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (context) =>
        Positioned(top: 40, left: 20, right: 20, child: CustomBanner(msg: msg)),
  );

  overlay.insert(overlayEntry);

  Future.delayed(Duration(seconds: 3)).then((_) {
    overlayEntry.remove();
  });
}
