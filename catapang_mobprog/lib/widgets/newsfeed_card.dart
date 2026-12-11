import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:catapang_mobprog/constants.dart';
import 'package:catapang_mobprog/widgets/custom_text.dart';

class NewsfeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageAsset;
  final String initials;
  final Color avatarColor;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageAsset,
    this.initials = 'U',
    this.avatarColor = fbPrimary,
  });

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  late int likes;
  bool isLiked = false;
  final TextEditingController commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 7.h,
      ),
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 21.r,
                  backgroundColor: widget.avatarColor,
                  child: Text(
                    widget.initials,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 14.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: 11.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 5.w),
                          Icon(Icons.public, size: 13.sp, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_horiz, color: Colors.grey, size: 23.sp),
              ],
            ),
            SizedBox(height: 12.h),
            CustomText(
              text: widget.postContent,
              fontSize: 13.sp,
              color: Colors.black,
            ),
            if (widget.imageAsset != null) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(5.r),
                child: Image.asset(
                  widget.imageAsset!,
                  width: double.infinity,
                  height: 205.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 205.h,
                      color: Colors.grey.shade200,
                      alignment: Alignment.center,
                      child: const Icon(Icons.image_not_supported, size: 40),
                    );
                  },
                ),
              ),
            ],
            SizedBox(height: 10.h),
            Row(
              children: [
                Icon(Icons.thumb_up, size: 15.sp, color: fbPrimary),
                SizedBox(width: 5.w),
                CustomText(
                  text: likes.toString(),
                  fontSize: 12.sp,
                  color: Colors.grey.shade700,
                ),
                const Spacer(),
                CustomText(
                  text: '12 Comments',
                  fontSize: 11.sp,
                  color: Colors.grey.shade600,
                ),
              ],
            ),
            Divider(height: 17.h),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() {
                        isLiked = !isLiked;
                        likes += isLiked ? 1 : -1;
                      });
                    },
                    icon: Icon(
                      isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      color: isLiked ? fbPrimary : Colors.grey.shade700,
                      size: 18.sp,
                    ),
                    label: Text(
                      'Like',
                      style: TextStyle(
                        color: isLiked ? fbPrimary : Colors.grey.shade700,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      FocusScope.of(context).requestFocus(FocusNode());
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Write a comment below.')),
                      );
                    },
                    icon: Icon(Icons.mode_comment_outlined,
                        color: Colors.grey.shade700, size: 18.sp),
                    label: Text('Comment',
                        style: TextStyle(
                            color: Colors.grey.shade700, fontSize: 12.sp)),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Share button pressed.')),
                      );
                    },
                    icon: Icon(Icons.share_outlined,
                        color: Colors.grey.shade700, size: 18.sp),
                    label: Text('Share',
                        style: TextStyle(
                            color: Colors.grey.shade700, fontSize: 12.sp)),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: 14.r,
                  backgroundColor: Colors.grey.shade300,
                  child: Icon(Icons.person, size: 17.sp, color: Colors.white),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: TextField(
                    controller: commentController,
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      hintStyle: TextStyle(fontSize: 12.sp),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: TextStyle(fontSize: 12.sp),
                  ),
                ),
                IconButton(
                  tooltip: 'Send comment',
                  onPressed: () {
                    if (commentController.text.trim().isNotEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Comment entered.')),
                      );
                      commentController.clear();
                    }
                  },
                  icon: Icon(Icons.send, color: fbPrimary, size: 19.sp),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
