import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_images/app_images.dart';
import '../../../util/helper/formate_time.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/home_scope_create_new_controller.dart';
import '../data/model/home_scope_project_details_model.dart';



class TasksContainer extends StatelessWidget {
  final List<Task>? tasks;
  final HomeScopeCreateNewController controller;
  const TasksContainer({super.key, required this.tasks,required this.controller});

  @override
  Widget build(BuildContext context) {
    if (tasks == null || tasks!.isEmpty) {
      return SizedBox();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
        border: Border.all(width: 1, color: Color(0xffebe7e5)),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: tasks!.length,
        itemBuilder: (context, index) {
          final task = tasks![index];
          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border(
                bottom: BorderSide(
                  width: 1,
                  color: index == tasks!.length - 1 ? Colors.transparent : Color(0xffe0e0e0),
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                // 🔥 STATUS TOGGLE HERE
                                controller.toggleStatus(
                                  id: task.id!,
                                  type: 'task',
                                );
                              },
                              child: Image.asset(
                                task.status == "completed" ? AppImages.ck : AppImages.unck,
                                height: 18.h,
                                width: 18.w,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.taskName ?? "N/A",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.style(
                                  fontSize: 14.sp,
                                  decoration: task.status == "completed"
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff121212),
                                ),
                              ),
                              SizedBox(height: 5.h),


                              Text(
                                task.startDate != null && task.endDate != null
                                    ? "${formatCustomDate(task.startDate!)} - ${formatCustomDate(task.endDate!)}"
                                    : "N/A",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyle.style(
                                  fontSize: 12.sp,
                                  decoration: task.status == "completed"
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xff717171),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Row(
                      children: [
                        Text(
                          task.cost != null ? "£${task.cost}" : "",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff717171),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: task.status == "completed" ? Color(0xffedf1e7) : Color(0xfffaede0),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            child: Text(
                              task.status ?? "",
                              style: AppTextStyle.style(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: task.status == "completed" ? Color(0xff6f913d) : Color(0xffDB6E00),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
