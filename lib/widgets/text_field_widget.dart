// import 'package:flutter/material.dart';

// class TextFieldWidget extends StatelessWidget {
//   const TextFieldWidget(
//       {super.key, this.hint, this.text1, this.text2, this.icon});
//   final String? text1;
//   final String? text2;
//   final String? hint;
//   final Icon? icon;

//   @override
//   Widget build(BuildContext context) {
//     return InputDecorator(
//       decoration: InputDecoration(
//         isDense: true,
//         label: icon == null ? Text(hint ?? '') : icon,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(
//             color: Colors.grey,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Text(
//             text1 ?? '',
//             style: const TextStyle(
//                 fontSize: 16,
//                 // fontWeight: FontWeight.w300,
//                 fontFamily: 'Lato',
//                 color: Colors.black),
//           ),
//           Text(
//             text2 ?? '',
//             style: const TextStyle(
//               fontSize: 16,
//               // fontWeight: FontWeight.w300,
//               color: Colors.black,
//               fontFamily: 'Lato',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../const/constant.dart';
import '../const/resizing.dart';

class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget(
      {super.key,
      this.hint,
      this.text1,
      this.text2,
      this.icon,
      this.isVisile,
      this.isFixed});

  final String? text1;
  final String? text2;
  final String? hint;
  final Icon? icon;
  final bool? isVisile;
  final bool? isFixed;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return InputDecorator(
      decoration: InputDecoration(
        isDense: true,
        label: icon == null ? Text(hint ?? '') : icon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.grey,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            text1 ?? '',
            style: TextStyle(
                fontSize: 14.0.sp(), fontFamily: 'Lato', color: Colors.black),
          ),
          Text(
            text2 ?? '',
            style: TextStyle(
              fontSize: 14.0.sp(),
              color: Colors.black,
              fontFamily: 'Lato',
            ),
          ),
          if (isVisile == true)
            isFixed != null
                ? isFixed!
                    ? Icon(
                        Icons.lock_outline_rounded,
                        color: primaryColor,
                      )
                    : const Icon(Icons.lock_open_outlined)
                : const Icon(Icons.lock),
        ],
      ),
    );
  }
}
