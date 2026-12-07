import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_font.dart';
import 'post_action_button.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String imageUrl;
  final String profileImageUrl;
  final String currentUserImage;
  final bool hasPlaceholder;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.currentUserImage = '',
    this.hasPlaceholder = false,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool liked = false;

  ImageProvider? _imageProvider(String url) {
    if (url.isEmpty) return null;
    if (url.startsWith('http')) return NetworkImage(url);
    return AssetImage(url);
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider? postImage = _imageProvider(widget.imageUrl);

    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: _imageProvider(widget.profileImageUrl),
                  child: widget.profileImageUrl.isEmpty
                      ? const Icon(Icons.person)
                      : null,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: widget.userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      children: [
                        CustomFont(
                          text: widget.date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          size: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            CustomFont(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            if (postImage != null)
              Container(
                width: double.infinity,
                height: ScreenUtil().setHeight(250),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: postImage,
                    fit: BoxFit.cover,
                  ),
                ),
              )
            else if (widget.hasPlaceholder)
              SizedBox(
                width: double.infinity,
                height: ScreenUtil().setHeight(250),
                child: const Placeholder(),
              ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            const Divider(),

            Row(
              children: [
                PostActionButton(
                  icon: liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  text: '${widget.numOfLikes + (liked ? 1 : 0)}',
                  onTap: () {
                    setState(() {
                      liked = !liked;
                    });
                  },
                ),
                PostActionButton(
                  icon: Icons.comment,
                  text: 'Comment',
                  onTap: () {},
                ),
                PostActionButton(
                  icon: Icons.share,
                  text: 'Share',
                  onTap: () {},
                ),
              ],
            ),

            const Divider(),

            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundImage: _imageProvider(widget.currentUserImage),
                  child: widget.currentUserImage.isEmpty
                      ? const Icon(Icons.person, size: 16)
                      : null,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(35),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(15),
                      ),
                    ),
                    child: CustomFont(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(10)),

            CustomFont(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}