// import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:syncfusion_flutter_calendar/calendar.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:intl/intl.dart';
//
// /// ---------------------- GOOGLE CALENDAR STYLE MAIN SCREEN ----------------------
// class GoogleCalendarStyleScreen extends StatefulWidget {
//   const GoogleCalendarStyleScreen({super.key});
//
//   @override
//   State<GoogleCalendarStyleScreen> createState() => _GoogleCalendarStyleScreenState();
// }
//
// class _GoogleCalendarStyleScreenState extends State<GoogleCalendarStyleScreen> {
//   int _currentIndex = 0; // 0=Month, 1=Week, 2=Day
//   DateTime _focusedDay = DateTime.now();
//   DateTime _selectedDay = DateTime.now();
//   CalendarFormat _calendarFormat = CalendarFormat.month;
//
//   // Google Calendar-like events data
//   final List<CalendarEvent> _events = [
//     CalendarEvent(
//       title: "Team Meeting",
//       description: "Weekly team sync",
//       startTime: DateTime.now().add(const Duration(hours: 9)),
//       endTime: DateTime.now().add(const Duration(hours: 10)),
//       color: Colors.blue,
//       isAllDay: false,
//       user: "You",
//     ),
//     CalendarEvent(
//       title: "Doctor Appointment",
//       description: "Annual checkup",
//       startTime: DateTime.now().add(const Duration(days: 1, hours: 14)),
//       endTime: DateTime.now().add(const Duration(days: 1, hours: 15)),
//       color: Colors.green,
//       isAllDay: false,
//       user: "Mom",
//     ),
//     CalendarEvent(
//       title: "Birthday Party",
//       description: "John's birthday celebration",
//       startTime: DateTime.now().add(const Duration(days: 2)),
//       endTime: DateTime.now().add(const Duration(days: 2, hours: 6)),
//       color: Colors.purple,
//       isAllDay: true,
//       user: "Dad",
//     ),
//     CalendarEvent(
//       title: "Grocery Shopping",
//       description: "Weekly grocery run",
//       startTime: DateTime.now().add(const Duration(days: 3, hours: 16)),
//       endTime: DateTime.now().add(const Duration(days: 3, hours: 17)),
//       color: Colors.orange,
//       isAllDay: false,
//       user: "You",
//     ),
//   ];
//
//   List<CalendarEvent> _getEventsForDay(DateTime day) {
//     return _events.where((event) {
//       return isSameDay(event.startTime, day) ||
//           (event.startTime.isBefore(day) && event.endTime.isAfter(day));
//     }).toList();
//   }
//
//   Widget _buildMonthView() {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Column(
//         children: [
//           // Custom header for month/year
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               SizedBox(
//                 width: 250.w,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.chevron_left),
//                       onPressed: () {
//                         setState(() {
//                           _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1);
//                         });
//                       },
//                     ),
//                     Text(
//                       DateFormat('MMMM yyyy').format(_focusedDay),
//                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.chevron_right),
//                       onPressed: () {
//                         setState(() {
//                           _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1);
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//
//               Container(
//                 margin: EdgeInsets.only(right: 20),
//                 padding: EdgeInsets.all(5.sp),
//                 decoration: BoxDecoration(
//                     color: Colors.brown.withOpacity(.1),
//                     borderRadius: BorderRadius.circular(10)
//                 ),
//                 child: Center(
//                   child:SvgPicture.asset(AppImages.listFilterIcon),
//                 ),
//               ),
//             ],
//           ),
//
//
//           // Days of week header
//           Container(
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey.shade300),
//             ),
//             child: Row(
//               children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
//                   .map((day) => Expanded(
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 8),
//                   decoration: BoxDecoration(
//                     border: Border(right: BorderSide(color: Colors.grey.shade300)),
//                   ),
//                   child: Text(
//                     day,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ),
//               ))
//                   .toList(),
//             ),
//           ),
//
//           // Custom calendar grid
//           Expanded(
//             child: _buildCustomCalendarGrid(),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildCustomCalendarGrid() {
//     final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
//     final lastDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month + 1, 0);
//     final daysInMonth = lastDayOfMonth.day;
//     final firstWeekday = firstDayOfMonth.weekday;
//     final startingOffset = firstWeekday - 1;
//     final totalCells = 42;
//     final List<Widget> dayWidgets = [];
//
//     final previousMonth = DateTime(_focusedDay.year, _focusedDay.month - 1, 1);
//     final daysInPreviousMonth = DateTime(_focusedDay.year, _focusedDay.month, 0).day;
//
//     for (int i = 0; i < startingOffset; i++) {
//       final day = daysInPreviousMonth - startingOffset + i + 1;
//       dayWidgets.add(_buildDayCell(
//         day: day,
//         isCurrentMonth: false,
//         date: DateTime(previousMonth.year, previousMonth.month, day),
//       ));
//     }
//
//     for (int day = 1; day <= daysInMonth; day++) {
//       dayWidgets.add(_buildDayCell(
//         day: day,
//         isCurrentMonth: true,
//         date: DateTime(_focusedDay.year, _focusedDay.month, day),
//       ));
//     }
//
//     final remainingCells = totalCells - dayWidgets.length;
//     final nextMonth = DateTime(_focusedDay.year, _focusedDay.month + 1, 1);
//
//     for (int day = 1; day <= remainingCells; day++) {
//       dayWidgets.add(_buildDayCell(
//         day: day,
//         isCurrentMonth: false,
//         date: DateTime(nextMonth.year, nextMonth.month, day),
//       ));
//     }
//
//     return GridView.builder(
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 7,
//         childAspectRatio: 99 / 170,
//       ),
//       itemCount: totalCells,
//       itemBuilder: (context, index) => dayWidgets[index],
//     );
//   }
//
//   Widget _buildDayCell({required int day, required bool isCurrentMonth, required DateTime date}) {
//     final isToday = isSameDay(date, DateTime.now());
//     final isSelected = isSameDay(date, _selectedDay);
//     final daysEvents = _getEventsForDay(date);
//
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => DayDetailsScreen(
//               selectedDate: date,
//               events: daysEvents,
//               onEventAdded: (newEvent) {
//                 setState(() {
//                   _events.add(newEvent);
//                 });
//               },
//             ),
//           ),
//         );
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey.shade300),
//           color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.transparent,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(4),
//               child: Text(
//                 day.toString(),
//                 style: TextStyle(
//                   fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
//                   color: isToday
//                       ? Colors.blue
//                       : isCurrentMonth
//                       ? Colors.black
//                       : Colors.grey,
//                   backgroundColor: isToday ? Colors.blue.withOpacity(0.1) : Colors.transparent,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                 child: Column(
//                   children: daysEvents.take(2).map((event) => GestureDetector(
//                     onTap: () {
//                       _showEventDetailsDialog(event);
//                     },
//                     child: Container(
//                       margin: const EdgeInsets.only(bottom: 1),
//                       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
//                       decoration: BoxDecoration(
//                         color: event.color.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 4,
//                             height: 12,
//                             color: event.color,
//                           ),
//                           const SizedBox(width: 4),
//                           Expanded(
//                             child: Text(
//                               event.title,
//                               style: const TextStyle(fontSize: 10),
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   )).toList(),
//                 ),
//               ),
//             ),
//             if (daysEvents.length > 2)
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => DayDetailsScreen(
//                         selectedDate: date,
//                         events: daysEvents,
//                         onEventAdded: (newEvent) {
//                           setState(() {
//                             _events.add(newEvent);
//                           });
//                         },
//                       ),
//                     ),
//                   );
//                 },
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 4.0),
//                   child: Text(
//                     '+ ${daysEvents.length - 2} more',
//                     style: const TextStyle(fontSize: 9, color: Colors.grey),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _showEventDetailsDialog(CalendarEvent event) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(event.title),
//         content: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Description: ${event.description}'),
//               const SizedBox(height: 8),
//               Text(
//                 event.isAllDay
//                     ? 'All Day'
//                     : 'Time: ${DateFormat('HH:mm').format(event.startTime)} - ${DateFormat('HH:mm').format(event.endTime)}',
//               ),
//               const SizedBox(height: 8),
//               Text('User: ${event.user}'),
//               const SizedBox(height: 8),
//               Row(
//                 children: [
//                   const Text('Color: '),
//                   Container(
//                     width: 20,
//                     height: 20,
//                     color: event.color,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Close'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildWeekView() {
//     return SfCalendar(
//       view: CalendarView.week,
//       showDatePickerButton: true,
//       todayHighlightColor: Colors.blue,
//       selectionDecoration: BoxDecoration(
//         color: Colors.blue.withOpacity(0.3),
//         border: Border.all(color: Colors.blue),
//         borderRadius: BorderRadius.circular(4),
//       ),
//       dataSource: _getCalendarDataSource(),
//       timeSlotViewSettings: const TimeSlotViewSettings(
//         timeInterval: Duration(hours: 1),
//         timeFormat: 'HH:mm',
//       ),
//       initialSelectedDate: _selectedDay,
//     );
//   }
//
//   Widget _buildDayView() {
//     return SfCalendar(
//       view: CalendarView.day,
//       showDatePickerButton: true,
//       todayHighlightColor: Colors.blue,
//       selectionDecoration: BoxDecoration(
//         color: Colors.blue.withOpacity(0.3),
//         border: Border.all(color: Colors.blue),
//         borderRadius: BorderRadius.circular(4),
//       ),
//       dataSource: _getCalendarDataSource(),
//       timeSlotViewSettings: const TimeSlotViewSettings(
//         timeInterval: Duration(minutes: 30),
//         timeFormat: 'HH:mm',
//       ),
//       initialSelectedDate: _selectedDay,
//     );
//   }
//
//   EventDataSource _getCalendarDataSource() {
//     List<Appointment> appointments = _events.map((event) {
//       return Appointment(
//         startTime: event.startTime,
//         endTime: event.endTime,
//         subject: event.title,
//         color: event.color,
//         notes: event.description,
//       );
//     }).toList();
//     return EventDataSource(appointments);
//   }
//
//   void _showSettingsMenu() {
//     showModalBottomSheet(
//       context: context,
//       builder: (context) => Container(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               leading: const Icon(Icons.calendar_month),
//               title: const Text('Month View'),
//               onTap: () {
//                 setState(() {
//                   _currentIndex = 0;
//                 });
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.calendar_view_week),
//               title: const Text('Week View'),
//               onTap: () {
//                 setState(() {
//                   _currentIndex = 1;
//                 });
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.calendar_view_day),
//               title: const Text('Day View'),
//               onTap: () {
//                 setState(() {
//                   _currentIndex = 2;
//                 });
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Family Flow'),
//         actions: [
//           IconButton(
//             icon: Row(
//               children: [
//                 Text(
//                   _currentIndex == 0 ? 'Month' : _currentIndex == 1 ? 'Week' : 'Day',
//                   style: const TextStyle(fontSize: 16),
//                 ),
//                 const SizedBox(width: 4),
//                 const Icon(Icons.keyboard_arrow_down_sharp),
//               ],
//             ),
//             onPressed: _showSettingsMenu,
//           ),
//
//           GestureDetector(
//             onTap: (){
//               _showAddEventDialog();
//             },
//             child: Container(
//               height: 35.h,
//               margin: EdgeInsets.only(right: 20),
//               padding: EdgeInsets.all(5.sp),
//               decoration: BoxDecoration(
//                   color: Colors.brown.withOpacity(.5),
//                   borderRadius: BorderRadius.circular(10)
//               ),
//               child: Center(
//                 child:Icon(Icons.add,color: Colors.white,),
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: IndexedStack(
//         index: _currentIndex,
//         children: [
//           _buildMonthView(),
//           _buildWeekView(),
//           _buildDayView(),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showAddEventDialog(),
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
//
//   void _showAddEventDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AddTaskDialog(
//         onEventAdded: (event) {
//           setState(() {
//             _events.add(event);
//           });
//           Navigator.pop(context);
//         },
//       ),
//     );
//   }
// }
//
// /// ---------------------- DAY DETAILS SCREEN ----------------------
// class DayDetailsScreen extends StatefulWidget {
//   final DateTime selectedDate;
//   final List<CalendarEvent> events;
//   final Function(CalendarEvent) onEventAdded;
//
//   const DayDetailsScreen({
//     super.key,
//     required this.selectedDate,
//     required this.events,
//     required this.onEventAdded,
//   });
//
//   @override
//   State<DayDetailsScreen> createState() => _DayDetailsScreenState();
// }
//
// class _DayDetailsScreenState extends State<DayDetailsScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(DateFormat('MMMM dd, yyyy').format(widget.selectedDate)),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.add),
//             onPressed: () {
//               showDialog(
//                 context: context,
//                 builder: (context) => AddTaskDialog(
//                   onEventAdded: (event) {
//                     widget.onEventAdded(event);
//                     setState(() {});
//                   },
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.grey.shade100,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   DateFormat('EEEE, MMMM dd, yyyy').format(widget.selectedDate),
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: widget.events.isEmpty
//                 ? const Center(
//               child: Text(
//                 'No events for this day',
//                 style: TextStyle(fontSize: 16, color: Colors.grey),
//               ),
//             )
//                 : ListView.builder(
//               itemCount: widget.events.length,
//               itemBuilder: (context, index) {
//                 final event = widget.events[index];
//                 return _buildEventItem(event);
//               },
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           showDialog(
//             context: context,
//             builder: (context) => AddTaskDialog(
//               onEventAdded: (event) {
//                 widget.onEventAdded(event);
//                 setState(() {});
//               },
//             ),
//           );
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
//
//   Widget _buildEventItem(CalendarEvent event) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
//       child: ListTile(
//         leading: Container(
//           width: 4,
//           height: 40,
//           color: event.color,
//         ),
//         title: Text(event.title),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(event.description),
//             const SizedBox(height: 4),
//             Text(
//               event.isAllDay
//                   ? 'All Day'
//                   : '${DateFormat('HH:mm').format(event.startTime)} - ${DateFormat('HH:mm').format(event.endTime)}',
//               style: const TextStyle(fontSize: 12),
//             ),
//           ],
//         ),
//         trailing: CircleAvatar(
//           backgroundColor: event.color,
//           radius: 12,
//           child: Text(
//             event.user[0],
//             style: const TextStyle(fontSize: 10, color: Colors.white),
//           ),
//         ),
//         onTap: () {
//           showDialog(
//             context: context,
//             builder: (context) => AlertDialog(
//               title: Text(event.title),
//               content: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('Description: ${event.description}'),
//                     const SizedBox(height: 8),
//                     Text(
//                       event.isAllDay
//                           ? 'All Day'
//                           : 'Time: ${DateFormat('HH:mm').format(event.startTime)} - ${DateFormat('HH:mm').format(event.endTime)}',
//                     ),
//                     const SizedBox(height: 8),
//                     Text('User: ${event.user}'),
//                   ],
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Close'),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
// /// ---------------------- EVENT MODEL ----------------------
// class CalendarEvent {
//   final String title;
//   final String description;
//   final DateTime startTime;
//   final DateTime endTime;
//   final Color color;
//   final bool isAllDay;
//   final String user;
//
//   CalendarEvent({
//     required this.title,
//     required this.description,
//     required this.startTime,
//     required this.endTime,
//     required this.color,
//     required this.isAllDay,
//     required this.user,
//   });
// }
//
// /// ---------------------- DATA SOURCE FOR SYNC FUSION CALENDAR ----------------------
//
// /// ---------------------- ADD EVENT DIALOG (Google Calendar Style) ----------------------
// class AddTaskDialog extends StatefulWidget {
//   final Function(CalendarEvent) onEventAdded;
//
//   const AddTaskDialog({super.key, required this.onEventAdded});
//
//   @override
//   State<AddTaskDialog> createState() => _AddTaskDialogState();
// }
//
// class _AddTaskDialogState extends State<AddTaskDialog> {
//   final TextEditingController _titleController = TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();
//
//   DateTime? startDate;
//   DateTime? endDate;
//   TimeOfDay? startTime;
//   TimeOfDay? endTime;
//   String assignedTo = "You";
//   String category = "Shopping";
//   Color selectedColor = Colors.blue;
//   bool isAllDay = false;
//   bool highPriority = false;
//
//   final List<String> people = ["You", "Mom", "Dad", "Alice", "Bob"];
//   final List<String> categories = ["Shopping", "Work", "Study", "Personal", "Health", "Family"];
//   final List<Color> colors = [
//     Colors.blue,
//     Colors.green,
//     Colors.red,
//     Colors.orange,
//     Colors.purple,
//     Colors.pink
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     startDate = DateTime.now();
//     endDate = DateTime.now().add(const Duration(hours: 1));
//     startTime = TimeOfDay.now();
//     endTime = TimeOfDay.now().replacing(hour: TimeOfDay.now().hour + 1);
//   }
//
//   Future<void> _selectDate(BuildContext context, bool isStart) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2100),
//     );
//     if (picked != null) {
//       setState(() {
//         if (isStart) {
//           startDate = picked;
//         } else {
//           endDate = picked;
//         }
//       });
//     }
//   }
//
//   Future<void> _selectTime(BuildContext context, bool isStart) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: isStart ? startTime! : endTime!,
//     );
//     if (picked != null) {
//       setState(() {
//         if (isStart) {
//           startTime = picked;
//         } else {
//           endTime = picked;
//         }
//       });
//     }
//   }
//
//   void _createEvent() {
//     if (_titleController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please enter a title')),
//       );
//       return;
//     }
//
//     if (startDate == null || endDate == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please select dates')),
//       );
//       return;
//     }
//
//     DateTime startDateTime = DateTime(
//       startDate!.year,
//       startDate!.month,
//       startDate!.day,
//       isAllDay ? 0 : startTime!.hour,
//       isAllDay ? 0 : startTime!.minute,
//     );
//
//     DateTime endDateTime = DateTime(
//       endDate!.year,
//       endDate!.month,
//       endDate!.day,
//       isAllDay ? 23 : endTime!.hour,
//       isAllDay ? 59 : endTime!.minute,
//     );
//
//     if (endDateTime.isBefore(startDateTime)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('End time cannot be before start time')),
//       );
//       return;
//     }
//
//     CalendarEvent newEvent = CalendarEvent(
//       title: _titleController.text,
//       description: _descriptionController.text.isEmpty ? "No description" : _descriptionController.text,
//       startTime: startDateTime,
//       endTime: endDateTime,
//       color: selectedColor,
//       isAllDay: isAllDay,
//       user: assignedTo,
//     );
//
//     widget.onEventAdded(newEvent);
//     Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "Add New Event",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.close),
//                     onPressed: () => Navigator.pop(context),
//                   )
//                 ],
//               ),
//
//               const SizedBox(height: 12),
//
//               // Event Title
//               TextField(
//                 controller: _titleController,
//                 decoration: InputDecoration(
//                   hintText: "Event Title",
//                   labelText: "Title",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 12),
//
//               // Event Description
//               TextField(
//                 controller: _descriptionController,
//                 decoration: InputDecoration(
//                   hintText: "Event Description",
//                   labelText: "Description",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 12),
//
//               // // All Day Toggle
//               // Row(
//               //   children: [
//               //     Checkbox(
//               //       value: isAllDay,
//               //       onChanged: (val) => setState(() => isAllDay = val ?? false),
//               //     ),
//               //     const Text("All Day Event"),
//               //   ],
//               // ),
//
//               const SizedBox(height: 12),
//
//               // Dates
//               Row(
//                 children: [
//                   Expanded(
//                     child: InkWell(
//                       onTap: () => _selectDate(context, true),
//                       child: InputDecorator(
//                         decoration: InputDecoration(
//                           labelText: "Start Date",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           startDate == null
//                               ? "Select Date"
//                               : DateFormat('MMM dd, yyyy').format(startDate!),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   if (!isAllDay) Expanded(
//                     child: InkWell(
//                       onTap: () => _selectTime(context, true),
//                       child: InputDecorator(
//                         decoration: InputDecoration(
//                           labelText: "Start Time",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           startTime == null
//                               ? "Select Time"
//                               : startTime!.format(context),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 12),
//
//               // End Date/Time
//               Row(
//                 children: [
//                   Expanded(
//                     child: InkWell(
//                       onTap: () => _selectDate(context, false),
//                       child: InputDecorator(
//                         decoration: InputDecoration(
//                           labelText: "End Date",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           endDate == null
//                               ? "Select Date"
//                               : DateFormat('MMM dd, yyyy').format(endDate!),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   if (!isAllDay) Expanded(
//                     child: InkWell(
//                       onTap: () => _selectTime(context, false),
//                       child: InputDecorator(
//                         decoration: InputDecoration(
//                           labelText: "End Time",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Text(
//                           endTime == null
//                               ? "Select Time"
//                               : endTime!.format(context),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 12),
//
//               // Assigned To
//               DropdownButtonFormField<String>(
//                 value: assignedTo,
//                 decoration: InputDecoration(
//                   labelText: "Assigned To",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 items: people.map((e) {
//                   return DropdownMenuItem(value: e, child: Text(e));
//                 }).toList(),
//                 onChanged: (val) => setState(() => assignedTo = val!),
//               ),
//
//               const SizedBox(height: 12),
//
//               // Category
//               DropdownButtonFormField<String>(
//                 value: category,
//                 decoration: InputDecoration(
//                   labelText: "Category",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 items: categories.map((e) {
//                   return DropdownMenuItem(value: e, child: Text(e));
//                 }).toList(),
//                 onChanged: (val) => setState(() => category = val!),
//               ),
//
//               const SizedBox(height: 12),
//
//               // Color Selection
//               const Text("Color", style: TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: colors.map((color) {
//                     bool isSelected = selectedColor == color;
//                     return GestureDetector(
//                       onTap: () {
//                         setState(() => selectedColor = color);
//                       },
//                       child: Container(
//                         margin: const EdgeInsets.only(right: 8),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: isSelected
//                               ? Border.all(color: Colors.black, width: 2)
//                               : null,
//                         ),
//                         child: CircleAvatar(backgroundColor: color, radius: 18),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ),
//
//               const SizedBox(height: 12),
//
//               // High Priority
//               Row(
//                 children: [
//                   Checkbox(
//                     value: highPriority,
//                     onChanged: (val) => setState(() => highPriority = val ?? false),
//                   ),
//                   const Text("High Priority"),
//                 ],
//               ),
//
//               const SizedBox(height: 16),
//
//               // Create Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.brown,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8)),
//                   ),
//                   onPressed: _createEvent,
//                   child: const Text(
//                     "Create Event",
//                     style: TextStyle(fontSize: 16, color: Colors.white),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }