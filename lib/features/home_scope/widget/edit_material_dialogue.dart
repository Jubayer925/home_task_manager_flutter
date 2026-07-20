import 'package:alexavierhar_flutter/util/app_images/app_images.dart';
import 'package:flutter/material.dart' hide Material;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../common/button/custom_elevated_button.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import 'package:flutter_svg/svg.dart';
import '../data/model/home_scope_project_details_model.dart';
import '../controller/home_scope_create_new_controller.dart';

class EditMaterialDialogue extends StatefulWidget {
  final List<Material> materials;

  /// projectId is required to call addHomeScopeMaterialData
  final int projectId;

  const EditMaterialDialogue({
    super.key,
    required this.materials,
    required this.projectId,
  });

  @override
  State<EditMaterialDialogue> createState() => _EditMaterialDialogueState();
}

class _EditMaterialDialogueState extends State<EditMaterialDialogue> {
  final HomeScopeCreateNewController _controller =
      Get.find<HomeScopeCreateNewController>();

  // ── edit state ────────────────────────────────────────────────────────────
  var addCost = 'yes';
  var selected = 'Pending';
  int? expandedIndex;

  late TextEditingController titleController;
  late TextEditingController descController;
  late TextEditingController projectCostController;

  // ── add-new-material state ────────────────────────────────────────────────
  bool _showAddForm = false;

  bool editTitleError = false;
  bool editDescError = false;
  bool editCostError = false;

  bool newTitleError = false;
  bool newDescError = false;
  bool newCostError = false;

  final TextEditingController _newTitleController = TextEditingController();
  final TextEditingController _newDescController = TextEditingController();
  final TextEditingController _newCostController = TextEditingController();

  var _newAddCost = 'no';

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    descController = TextEditingController();
    projectCostController = TextEditingController();
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    projectCostController.dispose();
    _newTitleController.dispose();
    _newDescController.dispose();
    _newCostController.dispose();
    super.dispose();
  }

  Future<bool?> _showDeleteConfirmDialog(
      BuildContext context, String materialName) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Text('Delete Material',
            style: AppTextStyle.style(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xff121212))),
        content: Text('Are you sure you want to delete "$materialName"?',
            style: AppTextStyle.style(
                fontSize: 14.sp, color: Colors.grey.shade700)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel',
                style: AppTextStyle.style(fontSize: 14.sp, color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete',
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    color: Colors.red,
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  // ── bind existing material into edit form ─────────────────────────────────
  void _bindMaterial(Material material) {
    titleController.text = material.materialName ?? '';
    descController.text = material.description ?? '';
    projectCostController.text = material.cost?.toString() ?? '';

    selected = material.status == 'delivered' ? 'Delivered' : 'Pending';
    addCost = material.cost != null ? 'yes' : 'no';
    
    editTitleError = false;
    editDescError = false;
    editCostError = false;
  }

  // ── submit: update existing material ─────────────────────────────────────
  Future<void> _handleUpdate() async {
    if (expandedIndex == null) return;
    
    bool hasError = false;
    if (titleController.text.trim().isEmpty) {
      editTitleError = true;
      hasError = true;
    }
    if (descController.text.trim().isEmpty) {
      editDescError = true;
      hasError = true;
    }
    if (addCost == 'yes' && projectCostController.text.trim().isEmpty) {
      editCostError = true;
      hasError = true;
    }
    
    if (hasError) {
      setState(() {});
      return;
    }

    final material = widget.materials[expandedIndex!];

    final success = await _controller.editMaterialData(
      id: material.id,
      materialName: titleController.text.trim(),
      materialDescription: descController.text.trim(),
      cost: addCost == 'yes'
          ? int.tryParse(projectCostController.text.trim())
          : null,
      status: selected.toLowerCase(), // pending / delivered
    );

    if (success == true) {
      final updatedMaterial = material.copyWith(
        materialName: titleController.text.trim(),
        description: descController.text.trim(),
        cost: addCost == 'yes'
            ? int.tryParse(projectCostController.text.trim())
            : null,
        status: selected.toLowerCase(),
      );
      Navigator.pop(context, updatedMaterial);
    }
  }

  // ── submit: add new material ──────────────────────────────────────────────
  Future<void> _handleAddMaterial() async {
    final name = _newTitleController.text.trim();
    final desc = _newDescController.text.trim();

    bool hasError = false;
    if (name.isEmpty) {
      newTitleError = true;
      hasError = true;
    }
    if (desc.isEmpty) {
      newDescError = true;
      hasError = true;
    }
    if (_newAddCost == 'yes' && _newCostController.text.trim().isEmpty) {
      newCostError = true;
      hasError = true;
    }
    
    if (hasError) {
      setState(() {});
      return;
    }

    final success = await _controller.addHomeScopeMaterialData(
      projectId: widget.projectId,
      materialName: name,
      materialDescription: desc,
      cost: _newAddCost == 'yes'
          ? int.tryParse(_newCostController.text.trim())
          : null,
    );

    if (success == true) {
      // Reset add form
      setState(() {
        _showAddForm = false;
        _newAddCost = 'no';
      });
      _newTitleController.clear();
      _newDescController.clear();
      _newCostController.clear();

      // Dismiss dialog so the screen refreshes
      Navigator.pop(context);
    }
  }

  // ── build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── HEADER ──────────────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Edit Materials",
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff121212),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(
                        AppImages.crossSvg,
                        height: 24.h,
                        width: 24.h,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25.h),

                // ── ADD NEW MATERIAL BUTTON ─────────────────────────────
                CustomContainerButton(
                  onTap: () {
                    setState(() {
                      _showAddForm = !_showAddForm;
                      if (_showAddForm) expandedIndex = null;
                    });
                  },
                  text:
                      _showAddForm ? 'Cancel Add Material' : 'Add New Material',
                  height: 40.h,
                  borderColor: AppColors.btnColor,
                  textColor: _showAddForm ? Colors.red : AppColors.btnColor,
                ),
                SizedBox(height: 12.h),

                // ── INLINE ADD FORM ─────────────────────────────────────
                if (_showAddForm) _buildAddForm(),

                SizedBox(height: 13.h),

                // ── MATERIAL LIST ───────────────────────────────────────
                if (widget.materials.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Text(
                      'No materials yet. Add one above.',
                      style: AppTextStyle.style(
                        fontSize: 13.sp,
                        color: Colors.grey,
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.materials.length,
                    itemBuilder: (context, index) {
                      final material = widget.materials[index];
                      final isExpanded = expandedIndex == index;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isExpanded
                                ? const Color(0xfff3f3f3)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xffe0e0e0)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // STATUS + ACTIONS
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xffF3F3F3),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        (material.status ?? 'pending')
                                            .toUpperCase(),
                                        style: AppTextStyle.style(
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (isExpanded) {
                                                expandedIndex = null;
                                              } else {
                                                expandedIndex = index;
                                                _showAddForm = false;
                                                _bindMaterial(material);
                                              }
                                            });
                                          },
                                          child: SvgPicture.asset(
                                            AppImages.penLine,
                                            height: 18.h,
                                            width: 18.w,
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        GestureDetector(
                                          onTap: () async {
                                            final confirm =
                                                await _showDeleteConfirmDialog(
                                              context,
                                              material.materialName ??
                                                  'this material',
                                            );
                                            if (confirm == true) {
                                              final success = await _controller
                                                  .deleteHomeScopeMaterial(
                                                materialId: material.id,
                                                projectId: widget.projectId,
                                              );
                                              if (success) {
                                                Navigator.pop(context);
                                              }
                                            }
                                          },
                                          child: SvgPicture.asset(
                                            AppImages.crossDelete,
                                            height: 20.h,
                                            width: 20.w,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                SizedBox(height: 12.h),

                                // TITLE
                                Text(
                                  '${material.materialName ?? 'Material'}'
                                  '${material.cost != null ? ' - £${material.cost}' : ''}',
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xff121212),
                                  ),
                                ),
                                SizedBox(height: 4.h),

                                // DESCRIPTION
                                Text(
                                  material.description ?? '',
                                  style: AppTextStyle.style(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xff121212),
                                  ),
                                ),

                                // ── EDIT FORM (inline) ──────────────────
                                if (isExpanded) ...[
                                  SizedBox(height: 20.h),
                                  Divider(color: const Color(0xffcfcfcf)),
                                  SizedBox(height: 20.h),

                                  // NAME
                                  CustomTextField(
                                    controller: titleController,
                                    hintText: 'Material name',
                                    onChanged: (val) {
                                      if (editTitleError) setState(() => editTitleError = false);
                                    },
                                    height: 48.h,
                                  ),
                                  if (editTitleError) ...[
                                    SizedBox(height: 4.h),
                                    Text('Material name is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                  ],
                                  SizedBox(height: 12.h),

                                  // STATUS
                                  Row(
                                    children: [
                                      Expanded(child: _statusBox('Pending')),
                                      SizedBox(width: 12.w),
                                      Expanded(child: _statusBox('Delivered')),
                                    ],
                                  ),
                                  SizedBox(height: 12.h),

                                  // DESCRIPTION
                                  CustomTextField(
                                    controller: descController,
                                    hintText: 'Description',
                                    onChanged: (val) {
                                      if (editDescError) setState(() => editDescError = false);
                                    },
                                    height: 70.h,
                                  ),
                                  if (editDescError) ...[
                                    SizedBox(height: 4.h),
                                    Text('Description is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                  ],
                                  SizedBox(height: 12.h),

                                  // COST
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          addCost =
                                              addCost == 'yes' ? 'no' : 'yes';
                                        }),
                                        child: Image.asset(
                                          addCost == 'yes'
                                              ? AppImages.ck
                                              : AppImages.unck,
                                          height: 18.h,
                                          width: 18.w,
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      const Text('Add cost'),
                                      SizedBox(width: 20.w),
                                      if (addCost == 'yes')
                                        Expanded(
                                          child: Row(
                                            children: [
                                              const Text('£'),
                                              SizedBox(width: 8.w),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    CustomTextField(
                                                      controller:
                                                          projectCostController,
                                                      hintText: 'Amount',
                                                      onChanged: (val) {
                                                        if (editCostError) setState(() => editCostError = false);
                                                      },
                                                      inputType: TextInputType.number,
                                                      height: 32.h,
                                                    ),
                                                    if (editCostError) ...[
                                                      SizedBox(height: 4.h),
                                                      Text('Cost is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                                                    ],
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                  SizedBox(height: 14.h),

                                  // BUTTONS
                                  Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => setState(
                                              () => expandedIndex = null),
                                          child: Container(
                                            height: 35.h,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: Colors.grey),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: const Text('Discard'),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Expanded(
                                        child: Obx(
                                          () => CustomElevatedButton(
                                            height: 35.h,
                                            backgroundColor:
                                                const Color(0xff121212),
                                            text: _controller
                                                    .isLoadingMaterialEdit.value
                                                ? 'Updating...'
                                                : 'Update',
                                            onPressed: _controller
                                                    .isLoadingMaterialEdit.value
                                                ? null
                                                : _handleUpdate,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Add New Material form widget ──────────────────────────────────────────
  Widget _buildAddForm() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xfff8f8f8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xffe0e0e0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'New Material',
            style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xff121212),
            ),
          ),
          SizedBox(height: 12.h),

          CustomTextField(
            controller: _newTitleController,
            hintText: 'Material name',
            onChanged: (val) {
              if (newTitleError) setState(() => newTitleError = false);
            },
            height: 48.h,
          ),
          if (newTitleError) ...[
            SizedBox(height: 4.h),
            Text('Material name is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
          ],
          SizedBox(height: 10.h),

          CustomTextField(
            controller: _newDescController,
            hintText: 'Description',
            onChanged: (val) {
              if (newDescError) setState(() => newDescError = false);
            },
            height: 70.h,
          ),
          if (newDescError) ...[
            SizedBox(height: 4.h),
            Text('Description is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
          ],
          SizedBox(height: 10.h),

          // COST
          Row(
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  _newAddCost = _newAddCost == 'yes' ? 'no' : 'yes';
                }),
                child: Image.asset(
                  _newAddCost == 'yes' ? AppImages.ck : AppImages.unck,
                  height: 18.h,
                  width: 18.w,
                ),
              ),
              SizedBox(width: 8.w),
              const Text('Add cost'),
              SizedBox(width: 20.w),
              if (_newAddCost == 'yes')
                Expanded(
                  child: Row(
                    children: [
                      const Text('£'),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              controller: _newCostController,
                              hintText: 'Amount',
                              onChanged: (val) {
                                if (newCostError) setState(() => newCostError = false);
                              },
                              inputType: TextInputType.number,
                              height: 32.h,
                            ),
                            if (newCostError) ...[
                              SizedBox(height: 4.h),
                              Text('Cost is required', style: TextStyle(color: Colors.red, fontSize: 12.sp)),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: 14.h),

          // SAVE BUTTON
          Obx(
            () => CustomElevatedButton(
              height: 40.h,
              backgroundColor: const Color(0xff121212),
              text: _controller.isLoadingAddMaterial.value
                  ? 'Saving...'
                  : 'Save Material',
              onPressed: _controller.isLoadingAddMaterial.value
                  ? null
                  : _handleAddMaterial,
            ),
          ),
        ],
      ),
    );
  }

  // ── Reusable status box ───────────────────────────────────────────────────
  Widget _statusBox(String value) {
    final isActive = selected == value;
    return GestureDetector(
      onTap: () => setState(() => selected = value),
      child: Container(
        height: 38.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xfff1f1f1) : Colors.transparent,
          border: Border.all(
            color: isActive ? const Color(0xff121212) : const Color(0xffCFDBD5),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(value),
      ),
    );
  }
}
