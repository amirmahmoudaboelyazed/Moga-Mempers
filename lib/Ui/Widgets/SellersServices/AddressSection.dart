import 'package:flutter/material.dart';
import 'package:skycash/Utils/FontSizeFile.dart';
import 'package:skycash/Utils/Language/translation_strings.dart';

class AddressSection extends StatefulWidget {
  @override
  State<AddressSection> createState() => _AddressSection();
}

class _AddressSection extends State<AddressSection> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      child: Column(
        children: [
          Container(
            width: size.width,
            margin: const EdgeInsets.fromLTRB(2, 10, 2, 5),
            child: Text(
              Translations.of(context)!.gov,
              style: TextStyle(
                color: Colors.black,
                fontSize: FontSizeFile.s_size,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
