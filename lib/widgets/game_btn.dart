import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/images_assets.dart';

class GameBtn extends StatelessWidget {
  final String title;
  final void Function(int) onClick;
  final int index;

  const GameBtn({
    super.key,
    required this.title,
    required this.onClick,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          onClick(index);
        },
        child: Container(
          alignment: Alignment.center,
          child: title.isNotEmpty
              ? SvgPicture.asset(
                  title == "x" ? AppImages.x : AppImages.o,
                  height: 90,
                  width: 90,
                )
              : null,
        ),
      ),
    );
  }
}
