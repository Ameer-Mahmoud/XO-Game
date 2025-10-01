import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/images_assets.dart';

class GameBtn extends StatelessWidget {
   String title;
  void Function(int) onClick ;
  int index;

   GameBtn({ required this.title, required this.onClick,required this.index});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: (){
          onClick (index);
        },
        child: Container(
          alignment: Alignment.center,
          child: title.isNotEmpty?
          SvgPicture.asset(title == "x"? AppImages.x: AppImages.o,height: 90,width: 90,)
          :null,
        ),
      ),
    );
  }
}
