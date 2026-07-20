import 'package:alexavierhar_flutter/features/falimy_flow_calender/controller/family_flow_controller.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/model/event_model.dart';
import 'package:alexavierhar_flutter/features/falimy_flow_calender/presentation/screens/daily_details_screen.dart';
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:alexavierhar_flutter/util/text_style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../../../common/widgets/custom_drawer.dart';
import '../../../settings/controller/settings_controller.dart';
import '../widget/add_task_dialouge_box.dart';
import '../widget/family_flow_filter_panel.dart';



class FamilyFlowCalendarStyleScreen extends StatefulWidget {
  static const String routeName = "/family_flow_calender_screen";
  const FamilyFlowCalendarStyleScreen({super.key});

  @override
  State<FamilyFlowCalendarStyleScreen> createState() => _FamilyFlowCalendarStyleScreenState();
}

class _FamilyFlowCalendarStyleScreenState extends State<FamilyFlowCalendarStyleScreen> {

  int _currentIndex = 0; // 0=Month, 1=Day
  DateTime _focusedDay = DateTime.now();
  final CalendarController _calendarController = CalendarController();
  bool _showFilter = false;
  final familyFlowController = Get.find<FamilyFlowController>();
  final settingsController = Get.find<SettingsController>();


  @override
  void initState() {
    super.initState();
    familyFlowController.getAllFamilyFlowTaskInfo();

    ever(familyFlowController.familyTaskList, (_) {
      _loadEventsFromApi();
    });
  }


  Color parseColor(String value) {
    try {
      // If HEX (#27c451)
      if (value.startsWith('#')) {
        String hex = value.replaceAll('#', '');
        if (hex.length == 6) {
          hex = "FF$hex"; // Add alpha
        }
        return Color(int.parse(hex, radix: 16));
      }

      // If decimal integer (e.g., 4294198070)
      return Color(int.parse(value));
    } catch (e) {
      return Colors.blue; // fallback
    }
  }

  // ====================== Add this function ======================
  void _loadEventsFromApi() {
    final events = <CalendarEvent>[];
    familyFlowController.familyTaskList.forEach((category, taskList) {
      for (var task in taskList) {
        events.add(
          CalendarEvent(
            id: task.id,
            title: task.title ?? '',
            startTime: task.date != null && task.startTime != null
                ? DateTime.parse("${task.date!.toIso8601String().split('T')[0]} ${task.startTime}")
                : DateTime.now(),
            endTime: task.date != null && task.endTime != null
                ? DateTime.parse("${task.date!.toIso8601String().split('T')[0]} ${task.endTime}")
                : DateTime.now().add(const Duration(hours: 1)),
            color: task.colorCode != null ? parseColor(task.colorCode!) : Colors.blue,
            isAllDay: false,
            user: task.assignedBy?.name ?? '',
            status: task.status,
            type: task.type,
            rawTask: task,
          ),
        );
      }
    });

    // সরাসরি assignAll ব্যবহার করুন
    familyFlowController.events.assignAll(events);
  }

  Widget _buildMonthView() {
    return Container(
      color: AppColors.backGroundColor,
      child: Column(
        children: [
          // Custom header for month/year
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 250.w,
                height: 70.h,
                child: Row(
                  children: [

                    Padding(
                      padding:EdgeInsets.only(left: 20.w),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1);
                          });
                        },
                        child: Container(
                          height: 32.h,
                          width: 32.w,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: const Color(0xFFBFAEA6),
                              width: 1.5,
                            ),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.chevron_left,
                              size: 22,
                              color: Color(0xFF121212), // figma icon color
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w,),

                    Text(
                      DateFormat('MMMM yyyy').format(_focusedDay),
                      style: AppTextStyle.body16(fontWeight: FontWeight.w600),
                    ),

                    SizedBox(width: 12.w,),

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1);
                        });

                      },
                      child: Container(
                        height: 32.h,
                        width: 32.w,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: const Color(0xFFBFAEA6),
                            width: 1.5,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.chevron_right,
                            size: 22,
                            color: Color(0xFF121212), // figma icon color
                          ),
                        ),
                      ),
                    )


                  ],
                ),
              ),

              GestureDetector(
                onTap: (){
                  setState(() {
                    _showFilter = !_showFilter;
                  });
                  print("----------Filter open--------");
                },

                child: Container(
                  margin: EdgeInsets.only(right: 20.w),
                  padding: EdgeInsets.all(5.sp),
                  decoration: BoxDecoration(
                      color: Colors.brown.withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: Center(
                    child:SvgPicture.asset(AppImages.listFilterIcon),
                  ),
                ),
              ),
            ],
          ),



          // Days of week header
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                  .map((day) => Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(right: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ))
                  .toList(),
            ),
          ),

          // Custom calendar grid
          Expanded(
            child: GestureDetector(
              onHorizontalDragEnd: (details) {
                int sensitivity = 8;
                if (details.primaryVelocity! > sensitivity) {
                  // Swipe Right -> Previous Month
                  setState(() {
                    _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1);
                  });
                } else if (details.primaryVelocity! < -sensitivity) {
                  // Swipe Left -> Next Month
                  setState(() {
                    _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1);
                  });
                }
              },
              child: _buildCustomCalendarGrid(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomCalendarGrid() {
    final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
    final lastDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month + 1, 0);
    final daysInMonth = lastDayOfMonth.day;
    final firstWeekday = firstDayOfMonth.weekday;
    final startingOffset = firstWeekday - 1;
    final totalCells = 42;
    final List<Widget> dayWidgets = [];

    final previousMonth = DateTime(_focusedDay.year, _focusedDay.month - 1, 1);
    final daysInPreviousMonth = DateTime(_focusedDay.year, _focusedDay.month, 0).day;

    for (int i = 0; i < startingOffset; i++) {
      final day = daysInPreviousMonth - startingOffset + i + 1;
      dayWidgets.add(_buildDayCell(
        day: day,
        isCurrentMonth: false,
        date: DateTime(previousMonth.year, previousMonth.month, day),
      ));
    }

    for (int day = 1; day <= daysInMonth; day++) {
      dayWidgets.add(_buildDayCell(
        day: day,
        isCurrentMonth: true,
        date: DateTime(_focusedDay.year, _focusedDay.month, day),
      ));
    }

    final remainingCells = totalCells - dayWidgets.length;
    final nextMonth = DateTime(_focusedDay.year, _focusedDay.month + 1, 1);

    for (int day = 1; day <= remainingCells; day++) {
      dayWidgets.add(_buildDayCell(
        day: day,
        isCurrentMonth: false,
        date: DateTime(nextMonth.year, nextMonth.month, day),
      ));
    }

    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 99 / 190,
      ),
      itemCount: totalCells,
      itemBuilder: (context, index) => dayWidgets[index],
    );
  }



  Widget _buildDayCell({
    required int day,
    required bool isCurrentMonth,
    required DateTime date,
  }) {
    final isToday = isSameDay(date, DateTime.now());
    final isSelected = isSameDay(date, _focusedDay);
    
    return Obx((){
      final daysEvents = familyFlowController.getEventsForDay(date);
      return GestureDetector(
        onTap: () {
          setState(() {
            _focusedDay = date;
            _calendarController.displayDate = date;
          });
        },

        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// --- Day Number ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(4),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.transparent,
                      shape: BoxShape.circle,
                      border: isToday && !isSelected ? Border.all(color: Colors.blue, width: 1.5) : null,
                    ),
                    child: Text(
                      day.toString(),
                      style: TextStyle(
                        fontWeight: (isSelected || isToday) ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? Colors.white
                            : isToday 
                                ? Colors.blue 
                                : isCurrentMonth
                                    ? Colors.black
                                    : Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),

              /// --- Events Section ---
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: daysEvents.take(2).map((event) {
                      final isCompleted = event.status?.toLowerCase() == 'completed' || event.status?.toLowerCase() == 'complete';
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.to(() => DailyDetailsScreen(selectedDate: date));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 1),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: isCompleted ? Colors.grey.shade400 : event.color,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                                      child: Text(
                                        event.title,
                                        style: AppTextStyle.style(
                                          fontSize: 10.sp,
                                          color: AppColors.whiteColor,
                                          decoration: isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          /// --- Minimum 2px Space Between Titles ---
                          SizedBox(height: 2.h),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),

              /// --- "+ more" Section ---
              if (daysEvents.length > 2)
                GestureDetector(
                  onTap: () {
                    Get.to(() => DailyDetailsScreen(selectedDate: date));
                  },
                  child: Padding(
                     padding: EdgeInsets.only(left: 6, bottom: 2.h),
                    child: Text(
                      'View More',
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }


  Widget _buildDayView() {
    return Container(
      color: AppColors.backGroundColor,
      child: Column(
        children: [
          // Custom header for month/year and filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 250.w,
                height: 70.h,
                child: Row(
                  children: [
                    Padding(
                      padding:EdgeInsets.only(left: 20.w),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _focusedDay = _focusedDay.subtract(const Duration(days: 7));
                            _calendarController.displayDate = _focusedDay;
                          });
                        },
                        child: Container(
                          height: 32.h,
                          width: 32.w,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: const Color(0xFFBFAEA6),
                              width: 1.5,
                            ),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.chevron_left,
                              size: 22,
                              color: Color(0xFF121212),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w,),

                    Text(
                      DateFormat('MMMM yyyy').format(_focusedDay),
                      style: AppTextStyle.body16(fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(width: 12.w,),

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _focusedDay = _focusedDay.add(const Duration(days: 7));
                          _calendarController.displayDate = _focusedDay;
                        });
                      },
                      child: Container(
                        height: 32.h,
                        width: 32.w,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(
                            color: const Color(0xFFBFAEA6),
                            width: 1.5,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.chevron_right,
                            size: 22,
                            color: Color(0xFF121212),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),

              GestureDetector(
                onTap: (){
                  setState(() {
                    _showFilter = !_showFilter;
                  });
                },
                child: Container(
                  margin: EdgeInsets.only(right: 20.w),
                  padding: EdgeInsets.all(5.sp),
                  decoration: BoxDecoration(
                      color: Colors.brown.withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: Center(
                    child:SvgPicture.asset(AppImages.listFilterIcon),
                  ),
                ),
              ),
            ],
          ),

          // Custom Week Strip
          GestureDetector(
            onHorizontalDragEnd: (details) {
              int sensitivity = 8;
              if (details.primaryVelocity! > sensitivity) {
                // Swipe Right -> Previous Week
                setState(() {
                  _focusedDay = _focusedDay.subtract(const Duration(days: 7));
                  _calendarController.displayDate = _focusedDay;
                });
              } else if (details.primaryVelocity! < -sensitivity) {
                // Swipe Left -> Next Week
                setState(() {
                  _focusedDay = _focusedDay.add(const Duration(days: 7));
                  _calendarController.displayDate = _focusedDay;
                });
              }
            },
            child: Container(
              height: 60.h,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                  top: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 50.w,
                    child: Center(
                      child: Text(
                        "All Day",
                        style: TextStyle(color: Colors.blueGrey, fontSize: 12.sp, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: List.generate(7, (index) {
                        final firstDayOfWeek = _focusedDay.subtract(Duration(days: _focusedDay.weekday - 1));
                        final day = firstDayOfWeek.add(Duration(days: index));
                        final isSelected = isSameDay(day, _focusedDay);
                        final isToday = isSameDay(day, DateTime.now());

                        return Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _focusedDay = day;
                                _calendarController.displayDate = day;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                border: Border(
                                  left: BorderSide(color: Colors.grey.shade300),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    DateFormat('E').format(day).substring(0, 1),
                                    style: TextStyle(color: Colors.blueGrey, fontSize: 12.sp, fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(height: 4.h),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                    decoration: BoxDecoration(
                                      color: isToday ? Colors.black : Colors.transparent,
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: Text(
                                      day.day.toString().padLeft(2, '0'),
                                      style: TextStyle(
                                        color: isToday ? Colors.white : (isSelected ? Colors.black : Colors.blueGrey),
                                        fontSize: 14.sp,
                                        fontWeight: (isToday || isSelected) ? FontWeight.bold : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // SfCalendar Day Timeline
          Expanded(
            child: Obx(() {
              return SfCalendar(
                controller: _calendarController,
                view: CalendarView.day,
                headerHeight: 0,
                viewHeaderHeight: 0,
                todayHighlightColor: Colors.blue,
                dataSource: _getCalendarDataSource(),
                initialDisplayDate: _focusedDay,
                onTap: (CalendarTapDetails details) {
                  if (details.targetElement == CalendarElement.appointment &&
                      details.appointments != null &&
                      details.appointments!.isNotEmpty) {
                    Get.to(() => DailyDetailsScreen(selectedDate: details.date ?? _focusedDay));
                  }
                },
                timeSlotViewSettings: TimeSlotViewSettings(
                  timeIntervalHeight: 80.h,
                  timeInterval: const Duration(minutes: 30),
                  timeFormat: 'h:mm a',
                  timeRulerSize: 50.w,
                  timeTextStyle: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                appointmentBuilder: (context, calendarAppointmentDetails) {
                  final Appointment appointment = calendarAppointmentDetails.appointments.first;
                  final isCompleted = appointment.color == Colors.grey.shade400;
                  return Container(
                    margin: const EdgeInsets.only(right: 8, bottom: 2),
                    decoration: BoxDecoration(
                      color: appointment.color,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            appointment.subject,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              decoration: isCompleted ? TextDecoration.lineThrough : null,
                            ),
                          ),
                        ),
                        if (appointment.location != null && appointment.location!.isNotEmpty)
                          CircleAvatar(
                            radius: 12.r,
                            backgroundColor: Colors.black26,
                            child: Text(
                              appointment.location![0].toUpperCase(),
                              style: TextStyle(fontSize: 10.sp, color: Colors.white),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }


  EventDataSource _getCalendarDataSource() {
    List<Appointment> appointments = familyFlowController.events.map((event) {
      final isCompleted = event.status?.toLowerCase() == 'completed' || event.status?.toLowerCase() == 'complete';
      return Appointment(
        id: event.id,
        startTime: event.startTime,
        endTime: event.endTime,
        subject: event.title,
        color: isCompleted ? Colors.grey.shade400 : event.color,
        notes: event.description,
        location: event.user,
      );
    }).toList();
    return EventDataSource(appointments);
  }


  void _showAddEventDialog() {
    if (settingsController.hasAddAccess("Family Flow")) {
      showDialog(
        context: context,
        builder: (context) => AddTaskDialog(
          onEventAdded: (event) {
            setState(() {
              familyFlowController.addEvent(event);
              // familyFlowController.events.add(event);
            });
            Navigator.pop(context);
          },
        ),
      );
    } else {
      settingsController.showAddDeniedMessage();
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      drawer: MyCustomDrawer(),

      appBar: AppBar(
        title:  Text('Family Flow', style: AppTextStyle.title18()),
        automaticallyImplyLeading: false,
        actions: [
          GestureDetector(
            onTap: () {
              setState(() {
                _currentIndex = _currentIndex == 0 ? 1 : 0;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                children: [
                  const Icon(Icons.sync, size: 18, color: Colors.black),
                  SizedBox(width: 4.w),
                  Text(_currentIndex == 0 ? 'Day' : 'Month', style: AppTextStyle.body14(color: Colors.black,fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),

          Obx(() {
            settingsController.currentUserAccess.keys;
            return GestureDetector(
              onTap: (){
                _showAddEventDialog();
              },

              child: Padding(
                padding: EdgeInsets.only(right: 12.w),
                child: SvgPicture.asset(AppImages.taskIcn,),
              ),

              // child: Container(
              //   height: 32.h,
              //   width: 32.w,
              //   margin: EdgeInsets.only(right: 20),
              //   padding: EdgeInsets.all(5.sp),
              //   decoration: BoxDecoration(
              //       color: Color(0XFFBF816C),
              //       borderRadius: BorderRadius.circular(10)
              //   ),
              //   child: SvgPicture.asset(AppImages.taskIcn,),
              // ),
            );
          }),
        ],
        leading: Builder(
          builder: (context) {
            return GestureDetector(
              onTap:  () => Scaffold.of(context).openDrawer(),
              child: Padding(
                padding: EdgeInsets.only(left: 8.w, bottom: 12.h, top: 12.h),
                child: SvgPicture.asset(
                  AppImages.drawerImage,
                  height: 20.h,
                  width: 20.w,
                ),
              ),
            );
          },
        ),
        backgroundColor: AppColors.backGroundColor,
      ),




      body: Stack(
        children: [

          /// Main content
          IndexedStack(
            index: _currentIndex,
            children: [
              _buildMonthView(),
              _buildDayView(),
            ],
          ),

          /// Filter overlay background (to detect outside taps)
          if (_showFilter)
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  setState(() => _showFilter = false);
                },
                child: Container(color: Colors.transparent),
              ),
            ),

          /// Filter overlay (Positioned must be DIRECT child)
          if (_showFilter)
            Positioned(
              top:56.h,
              left: 60.w,
              right: 16,
              child: FamilyFlowFilterPanel(
                onClose: () {
                  setState(() => _showFilter = false);
                },
                onApply: (data) {
                  setState(() {
                    _showFilter = false;
                    _currentIndex = data['view'] == 'timeline' ? 1 : 0;
                  });
                  final List<int> categoryIds = data['categories'] as List<int>;
                  final String status = data['status'];
                  // Call the API with filter parameters
                  familyFlowController.getAllFamilyFlowTaskInfo(
                    categoryId: categoryIds.isNotEmpty ? categoryIds.join(',') : null,
                    taskStatus: status != 'all' ? status : null,
                  );
                },
              ),
            ),
        ],
      ),


    );
  }


}