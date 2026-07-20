import 'package:alexavierhar_flutter/features/falimy_flow_calender/controller/family_flow_controller.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/model/event_model.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/widget/add_task_dialouge_box.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../data/model/family_flow_task_model.dart';

class DailyDetailsScreen extends StatelessWidget {
  final DateTime selectedDate;

  DailyDetailsScreen({super.key, required this.selectedDate});

  final familyFlowController = Get.find<FamilyFlowController>();

  void _showEditDialog(BuildContext context, Datum task) {
    showDialog(
      context: context,
      builder: (context) => AddTaskDialog(
        taskToEdit: task,
        onEventAdded: (event) {},
      ),
    );
  }

  Future<bool?> _showDeleteConfirmDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Task', style: AppTextStyle.title18()),
        content: Text('Are you sure you want to delete this task?', style: AppTextStyle.body14()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel', style: AppTextStyle.body14(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: AppTextStyle.body14(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(BuildContext context, CalendarEvent event) {
    final isCompleted = event.status?.toLowerCase() == 'completed' || event.status?.toLowerCase() == 'complete';
    final taskDateStr = DateFormat('MMMM dd, yyyy').format(event.startTime);
    final timeStr = event.isAllDay
        ? 'All Day'
        : '${DateFormat('h:mm a').format(event.startTime)} - ${DateFormat('h:mm a').format(event.endTime)}';

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Stack(
          children: [
            // Left Color Indicator
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 6.w,
              child: Container(
                color: isCompleted ? Colors.grey.shade400 : event.color,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 22.w, top: 16.w, right: 16.w, bottom: 0.w),
              child: AnimatedSize(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row: Type and Status Badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Type Badge
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: (isCompleted ? Colors.grey.shade300 : event.color).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              (event.type?.isNotEmpty == true ? event.type! : 'TASK').toUpperCase(),
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                                color: isCompleted ? Colors.grey.shade700 : event.color,
                              ),
                            ),
                          ),
                          // Status Badge
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: isCompleted ? Colors.green.withValues(alpha: 0.1) : Colors.orange.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              isCompleted ? 'COMPLETED' : 'PENDING',
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                                color: isCompleted ? Colors.green : Colors.orange,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      // Title
                      Text(
                        event.title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: isCompleted ? Colors.grey.shade500 : Colors.black87,
                          decoration: isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      if (event.description != null && event.description!.isNotEmpty) ...[
                        SizedBox(height: 6.h),
                        Text(
                          event.description!,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                      SizedBox(height: 12.h),
                      const Divider(height: 1, color: Color(0xffEEEEEE)),
                      SizedBox(height: 12.h),
                      
                      // Date, Time, Assigned info grid
                      Row(
                        children: [
                          Icon(Icons.calendar_today_outlined, size: 14.sp, color: Colors.grey.shade500),
                          SizedBox(width: 8.w),
                          Text(
                            taskDateStr,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          Icon(Icons.access_time, size: 14.sp, color: Colors.grey.shade500),
                          SizedBox(width: 8.w),
                          Text(
                            timeStr,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        children: [
                          Icon(Icons.person_outline, size: 14.sp, color: Colors.grey.shade500),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              'Assigned User: ${event.user.isNotEmpty ? event.user : 'Unassigned'}',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade700,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      
                      
                      SizedBox(height: 12.h),
                      const Divider(height: 1, color: Color(0xffEEEEEE)),
                      SizedBox(height: 8.h),
                      // Action buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Left side: Checkbox to complete task (only for tasks)
                          if (event.id != null && event.type?.toLowerCase() == 'task')
                            Expanded(
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 24.w,
                                    height: 24.h,
                                    child: Checkbox(
                                      value: isCompleted,
                                      activeColor: const Color(0xffBF816C),
                                      onChanged: (val) async {
                                        if (val != null) {
                                          await familyFlowController.completeFamilyFlowTask(event.id!);
                                        }
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Text(
                                      isCompleted ? 'Completed' : 'Pending',
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: isCompleted ? Colors.grey : Colors.black87,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            const SizedBox.shrink(),
                          // Right side: Edit & Delete Buttons
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Edit Button
                              if (event.rawTask != null)
                                IconButton(
                                  onPressed: () {
                                    _showEditDialog(context, event.rawTask!);
                                  },
                                  // icon: Icon(Icons.edit_outlined, size: 20.sp, color: const Color(0xffBF816C)),
                                  icon: SvgPicture.asset(AppImages.editIcon, height: 20.h, width: 20.w, colorFilter: const ColorFilter.mode(Color(0xffBF816C), BlendMode.srcIn)),
                                  tooltip: 'Edit',
                                  constraints: const BoxConstraints(),
                                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                                ),
                              // Delete Button
                              if (event.id != null)
                                IconButton(
                                  onPressed: () async {
                                    final confirm = await _showDeleteConfirmDialog(context);
                                    if (confirm == true) {
                                      final success = await familyFlowController.deleteFamilyFlowTask(event.id!);
                                      if (success) {
                                        // Optionally show confirmation
                                      }
                                    }
                                  },
                                  icon: Icon(Icons.delete_outline, size: 20.sp, color: Colors.red),
                                  tooltip: 'Delete',
                                  constraints: const BoxConstraints(),
                                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formattedDateTitle = DateFormat('EEEE, MMMM dd, yyyy').format(selectedDate);
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        title: Text('Task Details', style: AppTextStyle.title18()),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 20.sp),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: AppColors.backGroundColor,
        elevation: 1,
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(top: 16.h, left: 16.w,right: 16.w),
            color: AppColors.backGroundColor,
            child: Text(
              formattedDateTitle,
              style: AppTextStyle.title18(),
              // textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 8.h,),
          
          // Tasks List
          Expanded(
            child: Obx(() {
              final daysEvents = familyFlowController.getEventsForDay(selectedDate);
              
              if (daysEvents.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_today_outlined, size: 64.sp, color: Colors.grey.shade400),
                      SizedBox(height: 16.h),
                      Text(
                        'No events for this day',
                        style: TextStyle(fontSize: 16.sp, color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                );
              }
              
              return ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: daysEvents.length,
                itemBuilder: (context, index) {
                  return _buildTaskItem(context, daysEvents[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
