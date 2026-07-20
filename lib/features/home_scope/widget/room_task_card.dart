import 'package:alexavierhar_flutter/features/home_scope/widget/progress_bar.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoomTaskCard extends StatefulWidget {
  final String title;
  final String lastClean;
  final String every;
  final String status;
  final List<Color> colors;
  final Color bgColor;
  final int complete;
  final int total;
  final Color statusColor;
  final String ckIcon;
  final String userName;
  final Future<bool?> Function()? onToggleTask;
  final bool isCompleted;
  final bool isToggleDisabled;

  const RoomTaskCard({
    super.key,
    required this.title,
    required this.lastClean,
    required this.every,
    required this.status,
    required this.colors,
    required this.bgColor,
    required this.total,
    required this.complete,
    required this.ckIcon,
    required this.statusColor,
    required this.userName,
    this.onToggleTask,
    required this.isCompleted,
    this.isToggleDisabled = false,

    // required this.editButtonTap
  });

  @override
  _RoomTaskCardState createState() => _RoomTaskCardState();
}

class _RoomTaskCardState extends State<RoomTaskCard> {
  late String _currentIcon;
  late Color _currentStatusColor;
  late Color _currentBgColor;
  late String _currentStatus;
  bool _isToggling = false;

  @override
  void initState() {
    super.initState();
    _currentIcon = widget.ckIcon;
    _currentStatusColor = widget.statusColor;
    _currentBgColor = widget.bgColor;
    _currentStatus = widget.status;
  }

  @override
  void didUpdateWidget(covariant RoomTaskCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync all status properties when parent updates
    if (widget.ckIcon != oldWidget.ckIcon ||
        widget.statusColor != oldWidget.statusColor ||
        widget.bgColor != oldWidget.bgColor ||
        widget.status != oldWidget.status) {
      setState(() {
        _currentIcon = widget.ckIcon;
        _currentStatusColor = widget.statusColor;
        _currentBgColor = widget.bgColor;
        _currentStatus = widget.status;
      });
    }
  }

  Future<void> _toggleIcon() async {
    if (_isToggling) return;
    
    if (widget.isToggleDisabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Great job! The room is fully clean ",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    _isToggling = true;

    try {
      final success = await widget.onToggleTask?.call();
      // The parent screen will handle the state update and pass new values
      // didUpdateWidget will be called to sync the UI
    } finally {
      _isToggling = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff121212),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // GestureDetector(
                    //     onTap: widget.editButtonTap,
                    //     child: SvgPicture.asset(AppImages.bigPenIcon, height: 24.h, width: 24.w,)
                    // ),
                    // SizedBox(width: 10.w,),

                    GestureDetector(
                      onTap: _toggleIcon,
                      child: Opacity(
                        opacity: widget.isToggleDisabled ? 0.4 : 1.0,
                        child: Image.asset(
                          _currentIcon,
                          height: 18.h,
                          width: 18.w,
                        ),
                      ),
                    ),

                    // GestureDetector(
                    //     onTap: widget.editButtonTap,
                    //     child: Icon(Icons.delete)
                    // ),
                  ],
                )
              ],
            ),
            Text(
              "Last cleanup: ${widget.lastClean}",
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: const Color(0xff121212),
              ),
            ),
            SizedBox(height: 15.h),
            Row(
              children: [
                ClipOval(
                  child: Image.asset(
                    AppImages.profilePic,
                    height: 21.h,
                    width: 21.w,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10.w),
                Text(
                  widget.userName,
                  style: AppTextStyle.style(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff121212),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.every,
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff121212),
                  ),
                ),
                Text(
                  _currentStatus,
                  style: AppTextStyle.style(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: _currentStatusColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 9.h),
            HomeProgressBar(
              completeValue: widget.complete,
              mainValue: widget.total,
              backgroundColor: _currentBgColor,
              progressColors: [_currentStatusColor, _currentStatusColor],
            ),
          ],
        ),
      ),
    );
  }
}
