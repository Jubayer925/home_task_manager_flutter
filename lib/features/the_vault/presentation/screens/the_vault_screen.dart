import 'package:alexavierhar_flutter/util/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../common/widgets/cuatom_app_bar.dart';
import '../../../../common/widgets/custom_drawer.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../settings/controller/settings_controller.dart';
import '../../controller/vault_controller.dart';
import '../widget/add_document_dialogue.dart';
import '../widget/filtering.dart';
import '../widget/document_preview_dialog.dart';
import '../widget/edit_document_dialogue.dart';


class TheVaultScreen extends StatelessWidget {
  static const String routeName = '/insurance_warranty_screen';
   TheVaultScreen({super.key});

   final VaultController controller = Get.find<VaultController>();
   final SettingsController settingsController = Get.find<SettingsController>();
    final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyCustomDrawer(),
      backgroundColor: AppColors.backGroundColor,
      appBar: CustomAppBar(
        title: 'The Vault',
        action: Obx(() {
          settingsController.currentUserAccess.keys;
          return GestureDetector(
            onTap: () {
              if (settingsController.hasAddAccess("The Vault")) {
                showDialog(
                  context: context,
                  builder: (context) =>  AddDocumentDialogue(),
                );
              } else {
                settingsController.showAddDeniedMessage();
              }
            },
            child: SvgPicture.asset(AppImages.taskIcn,),
          );
        }),
      ),
      body: RefreshIndicator(
        onRefresh: () => controller.refreshAllData(),
        color: AppColors.btnColor,
        backgroundColor: AppColors.backGroundColor,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                /// ---------- First List (Alerts) ----------
                SizedBox(
                  child: Obx((){

                    if (controller.isLoadingVaultNotificationData.value) {
                      return Column(
                        children: List.generate(2, (index) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 15),
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey.shade300,
                              highlightColor: Colors.grey.shade100,
                              child: Container(
                                height: 60.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    }


                    if(controller.notificationList.isEmpty){
                      return SizedBox.shrink();
                    }

                    return ListView.builder(
                      itemCount: controller.notificationList.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = controller.notificationList[index];
                        return Padding(
                          padding: const EdgeInsets.only(top: 15),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xfff2e0dc),
                              border: const Border(
                                left: BorderSide(width: 2, color: Color(0xffDB0F00)),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SvgPicture.asset(
                                    AppImages.alertSvg,
                                    height: 16.h,
                                    width: 16.w,
                                  ),
                                  SizedBox(width: 6.w),
                                  Expanded(
                                    child: Text(
                                      item.message ?? "",
                                      style: AppTextStyle.style(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xff121212),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 6.w),
                                  GestureDetector(
                                    onTap: () async {
                                      final confirm = await showDialog(
                                        context: context,
                                        builder: (_) {
                                          return AlertDialog(
                                            title: Text(
                                              "Remove Notification",
                                              style: AppTextStyle.title18(),
                                            ),
                                            content: Text(
                                              "Are you sure you want to remove this notification?",
                                              style: AppTextStyle.style(fontSize: 14.sp),
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(context, false),
                                                child: const Text("Cancel"),
                                              ),
                                              TextButton(
                                                onPressed: () => Navigator.pop(context, true),
                                                child: const Text("Remove"),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                      if (confirm == true) {
                                        await controller.removeNotification(id: item.id, context: context);
                                      }
                                    },
                                    child: SvgPicture.asset(
                                      AppImages.crossSvg,
                                      height: 16.h,
                                      width: 16.w,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),

                SizedBox(height: 20.h),
                /// ---------- Header ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Document List",
                      style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff121212),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                CustomTextField(
                  hintText: "Search Documents...",
                  controller: searchController,
                  fieldColor: Color(0xffebe8e5),
                  borderColor: Colors.transparent,
                  height: 36.h,
                  radius: 8.0,
                  leftIcon: SvgPicture.asset(AppImages.search, height: 18.h, width: 18.w,),
                  onChanged: (value) {
                    String? category;
                    // Only pass category if it's not 'All'
                    if (controller.selectedFilter.value != 'All') {
                      category = controller.selectedFilter.value.toLowerCase();
                    }

                    controller.searchVaultInfo(
                      categoryName: category, // This will be null for 'All' category
                      search: value,
                    );
                  },

                ),

                SizedBox(height: 12.h),

                Filtering(controller: controller),
                SizedBox(height: 10.h),

                /// ---------- Second List (Documents) ----------

                Obx((){

                  if (controller.isLoadingVaultData.value) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 50.0),
                      child: Center(child: CircularProgressIndicator(color: AppColors.btnColor,)),
                    );
                  }

                  if (controller.documentationList.isEmpty) {
                    return Center(
                      child: Padding(
                        padding:EdgeInsets.symmetric(horizontal: 14,vertical: 90.h),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              AppImages.vaultEmpty,
                              height: 100.h,
                              width: 100.w,
                            ),

                            SizedBox(height: 14.h),


                            Text(
                              'No documents stored yet',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.title18().copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            SizedBox(height: 9.h),

                            Text(
                              "Tap '+' to keep all your important home documents in one secure place, including insurance,warranties and inspection reports",
                              textAlign: TextAlign.center,
                              style: AppTextStyle.style(
                                fontSize: 14.sp,
                                color: const Color(0xff121212).withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    // return Padding(
                    //   padding: const EdgeInsets.only(top: 50),
                    //   child: Text("No documents found."),
                    // );
                  }

                  return ListView.builder(
                    itemCount: controller.documentationList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final doc = controller.documentationList[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Dismissible(
                          key: Key(doc.id.toString()),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: const Color(0xffE8D7D7),
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          confirmDismiss: (direction) async {
                            if (!settingsController.hasEditAccess("The Vault")) {
                              settingsController.showEditDeniedMessage();
                              return false;
                            }
                            final confirm = await showDialog(
                              context: context,
                              builder: (_) {
                                return AlertDialog(
                                  title: Text(
                                    "Delete Document",
                                    style: AppTextStyle.title18(),
                                  ),
                                  content: Text(
                                    "Are you sure you want to delete this document?",
                                    style: AppTextStyle.style(fontSize: 14.sp),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, false),
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, true),
                                      child: const Text("Delete"),
                                    ),
                                  ],
                                );
                              },
                            );
                            if (confirm == true) {
                              await controller.deleteDocument(id: doc.id);
                              return true;
                            }
                            return false;
                          },
                          onDismissed: (direction) {
                            controller.deleteDocument(id: doc.id);
                          },
                          child: GestureDetector(
                            onTap: () {
                              if (!settingsController.hasEditAccess("The Vault")) {
                                settingsController.showEditDeniedMessage();
                                return;
                              }
                              showDialog(
                                context: context,
                                builder: (context) => EditDocumentDialogue(doc: doc),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 15),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                              AppImages.documentSvg,
                                            ),
                                            SizedBox(width: 12.w),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    doc.name ?? "",
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: AppTextStyle.style(
                                                      fontSize: 16.sp,
                                                      fontWeight: FontWeight.w600,
                                                      color: const Color(0xff121212),
                                                    ),
                                                  ),
                                                  Text.rich(
                                                    TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: "${doc.status ?? ""}".capitalizeFirst,
                                                          style: AppTextStyle.style(
                                                            fontSize: 12.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: (doc.status?.toLowerCase() == 'active' || doc.status?.toLowerCase() == 'warranty' || doc.status?.toLowerCase() == 'insurance')
                                                                ? const Color(0xff00B612)
                                                                : const Color(0xffDB0F00),
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: "  •  Expires on ${doc.expirationDate ?? ""}",
                                                          style: AppTextStyle.style(
                                                            fontSize: 12.sp,
                                                            fontWeight: FontWeight.w400,
                                                            color: const Color(0xff888888),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Obx(() {
                                        final isDownloading = controller.downloadingStates[doc.id] ?? false;
                                        final progress = controller.downloadProgress[doc.id] ?? 0.0;

                                        if (isDownloading) {
                                          return SizedBox(
                                            height: 24.h,
                                            width: 24.w,
                                            child: CircularProgressIndicator(
                                              value: progress > 0 ? progress : null,
                                              strokeWidth: 2.5,
                                              color: AppColors.btnColor,
                                            ),
                                          );
                                        }

                                        return GestureDetector(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (context) => DocumentPreviewDialog(doc: doc),
                                            );
                                          },
                                          child: SvgPicture.asset(
                                            AppImages.downLoadImage,
                                            height: 24.h,
                                            width: 24.w,
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                  SizedBox(height: 15.h),
                                  Container(
                                    height: 1.h,
                                    width: double.infinity,
                                    color: const Color(0xffececec),
                                  ),
                                  SizedBox(height: 12.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Expiry",
                                        style: AppTextStyle.style(
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff888888),
                                        ),
                                      ),
                                      Text(
                                        "${doc.remainingDays ?? 0} Days Remaining",
                                        style: AppTextStyle.style(
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 6.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        doc.type?.toLowerCase() == 'warranty' ? "Product" : "Provider",
                                        style: AppTextStyle.style(
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff888888),
                                        ),
                                      ),
                                       Text(
                                         (doc.type?.toLowerCase() == 'warranty'
                                             ? doc.product
                                             : doc.provider) ?? "N/A",
                                         style: AppTextStyle.style(
                                           fontSize: 13.sp,
                                           fontWeight: FontWeight.w400,
                                           color: const Color(0xff121212),
                                         ),
                                       ),
                                    ],
                                  ),
                                  SizedBox(height: 6.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Coverage Length",
                                        style: AppTextStyle.style(
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff888888),
                                        ),
                                      ),
                                      Text(
                                        doc.coverageLength,
                                        style: AppTextStyle.style(
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff121212),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                    },
                  );
                })

              ],
            ),
          ),
        ),
      ),
    );
  }
}

