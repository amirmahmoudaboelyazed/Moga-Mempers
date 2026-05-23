// import 'dart:io';
//
// import 'package:flutter/cupertino.dart';
//
// import '../../../Datebase/DatebaseRepositry.dart';
//
// class ProviderImage extends StatefulWidget {
//   final String icon;
//   final String name;
//   final int providerId;
//   final double width;
//   final double height;
//
//   const ProviderImage({
//     required this.icon,
//     required this.name,
//     required this.providerId,
//     required this.width,
//     required this.height,
//   });
//
//   @override
//   State<ProviderImage> createState() => _ProviderImageState();
// }
//
// class _ProviderImageState extends State<ProviderImage> {
//   bool _retryAttempted = false;
//
//   @override
//   Widget build(BuildContext context) {
//     if (widget.icon.isEmpty) {
//       return _placeholder();
//     }
//
//     // ✅ Local file
//     if (widget.icon.startsWith('/')) {
//       final file = File(widget.icon);
//       return file.existsSync()
//           ? Image.file(
//         file,
//         width: widget.width,
//         height: widget.height,
//         fit: BoxFit.fill,
//         errorBuilder: (_, __, ___) => _placeholder(),
//       )
//           : _placeholder();
//     }
//
//     // 🔁 URL → retry
//     return Image.network(
//       widget.icon,
//       width: widget.width,
//       height: widget.height,
//       fit: BoxFit.fill,
//       errorBuilder: (_, __, ___) => _placeholder(),
//       loadingBuilder: (context, child, progress) {
//         if (progress == null && !_retryAttempted) {
//           _retryAttempted = true;
//           _retrySave(widget.icon);
//         }
//         return child;
//       },
//     );
//   }
//
//   Widget _placeholder() => Image.asset(
//     "assets/images/app_logo.png",
//     width: widget.width,
//     height: widget.height,
//     fit: BoxFit.fill,
//   );
//
//   Future<void> _retrySave(String url) async {
//     final fileName = '${widget.providerId}.png';
//     final file = await DataBaseRepositry.saveImage(url, fileName);
//
//     if (file != null) {
//       await DataBaseRepositry.retrySaveProviderIconById(
//         providerId:widget.providerId.toString(),
//         providerName:  widget.name.toString(),
//         iconUrl:  file.path
//       );
//       if (mounted) setState(() {});
//     }
//   }
// }
