import '../widgets/custom_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation(
      {super.key,
      required this.name,
      required this.post,
      required this.description,
      this.imageUrl = '',
      this.icon});

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;

  ImageProvider _imageProvider(String url) {
    if (url.startsWith('http')) return NetworkImage(url);
    return AssetImage(url);
  }

  Widget _leading() {
    if (icon != null) return icon!;
    if (imageUrl.isNotEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundImage: _imageProvider(imageUrl),
      );
    }
    return Icon(
      Icons.person,
      size: ScreenUtil().setSp(50),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _leading(),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomFont(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
              CustomFont(
                text: post,
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ),
              CustomFont(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}