
import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/family_flow_controller.dart';

class FamilyFlowFilterPanel extends StatefulWidget {
  final VoidCallback onClose;
  final Function(Map<String, dynamic>) onApply;

  const FamilyFlowFilterPanel({super.key, required this.onClose, required this.onApply,});

  @override
  State<FamilyFlowFilterPanel> createState() => _FamilyFlowFilterPanelState();

}

class _FamilyFlowFilterPanelState extends State<FamilyFlowFilterPanel> {
  final familyFlowController = Get.find<FamilyFlowController>();
  bool isCalendar = true;

  /// Category Selection
  Map<int, bool> selectedCategoryIds = {};

  @override
  void initState() {
    super.initState();
    // Ensure we have categories
    if (familyFlowController.categoryList.isEmpty) {
      familyFlowController.getAllCategoriesInfo();
    }
  }

  /// Priority
  String priority = "high"; // all | high

  /// Status
  String status = "overdue"; // upcoming | overdue | completed

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(16),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.75,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
              /// Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("All Filters",
                      style: AppTextStyle.body16(
                          fontWeight: FontWeight.w600)
                  ),
                  GestureDetector(
                    onTap: _clearAll,
                    child: Text("Clear",
                        style: AppTextStyle.body14(
                            fontWeight: FontWeight.w600,color: Colors.red)
                        // style: TextStyle(color: Colors.red)
                    ),
                  ),
                ],
              ),
          
              SizedBox(height: 12.h),
          
              /// Calendar / Timeline
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    _tab("Calendar", isCalendar, () {
                      setState(() => isCalendar = true);
                    }),
                    _tab("Timeline", !isCalendar, () {
                      setState(() => isCalendar = false);
                    }),
                  ],
                ),
              ),
          
              SizedBox(height: 16),
          
              Text("CATEGORY", style: TextStyle(color: Colors.grey)),
              Obx(() {
                if (familyFlowController.isCategoryLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (familyFlowController.categoryList.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text("No categories available"),
                  );
                }
                return Column(
                  children: familyFlowController.categoryList.map((cat) {
                    return _categoryTile(cat.id ?? -1, cat.name ?? "Unknown");
                  }).toList(),
                );
              }),
          
              Divider(),
          
              Text("PRIORITY", style: TextStyle(color: Colors.grey)),
              RadioGroup<String>(
                groupValue: priority,
                onChanged: (v) => setState(() => priority = v!),
                child: Column(
                  children: [
                    _radioItem("All Priorities", "all"),
                    _radioItem("High Priority Only", "high"),
                  ],
                ),
              ),

          
              Divider(),
          
              Text("TASK STATUS", style: TextStyle(color: Colors.grey)),
              RadioGroup<String>(
                groupValue: status,
                onChanged: (v) => setState(() => status = v!),
                child: Column(
                  children: [
                    _radioItem("Upcoming Tasks", "upcoming"),
                    _radioItem("Overdue Tasks", "overdue"),
                    _radioItem("Completed Tasks", "completed"),
                  ],
                ),
              ),

          
              SizedBox(height: 16),
          
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    List<int> selectedIds = [];
                    selectedCategoryIds.forEach((key, value) {
                      if (value) selectedIds.add(key);
                    });

                    widget.onApply({
                      "view": isCalendar ? "calendar" : "timeline",
                      "categories": selectedIds,
                      "priority": priority,
                      "status": status,
                    });
                  },
                  child: Text("Apply Filters",style: AppTextStyle.body16(color: AppColors.whiteColor,fontWeight: FontWeight.w600),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------- Helpers ----------

  Widget _tab(String title, bool selected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(title,
                style: TextStyle(
                    color: selected ? Colors.black : Colors.grey)),
          ),
        ),
      ),
    );
  }

  Widget _categoryTile(int id, String title) {
    if (id == -1) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyle.body14(),
          ),
          Checkbox(
            value: selectedCategoryIds[id] ?? false,
            onChanged: (v) {
              setState(() => selectedCategoryIds[id] = v!);
            },

            ///  CHECK ICON COLOR
            checkColor: Colors.white,

            /// BOX COLOR (checked / unchecked)
            fillColor: WidgetStateProperty.resolveWith<Color>(
                  (states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color(0Xff0959FB); // blue when checked
                }
                return const Color(0xFFE5E7EB); // light grey when unchecked
              },
            ),

            /// BORDER (unchecked)
            side: const BorderSide(
              color: Color(0xFFE5E7EB),
              width: 1,
            ),

            ///  ROUNDED SQUARE
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }



  Widget _radioItem(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Radio<String>(
          value: value,
          activeColor: const Color(0Xff0959FB),
        ),
      ],
    );
  }


  void _clearAll() {
    setState(() {
      selectedCategoryIds.clear();
      priority = "all";
      status = "upcoming";
      isCalendar = true;
    });
  }
}
