import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/vault_controller.dart';
import '../../data/model/vault_response_model.dart';

class DocumentPreviewDialog extends StatelessWidget {
  final DocumentationModel doc;
  final VaultController controller = Get.find<VaultController>();

  DocumentPreviewDialog({super.key, required this.doc});

  bool get _isImage {
    final pathStr = (doc.path ?? '').toLowerCase();
    return pathStr.endsWith('.jpg') ||
        pathStr.endsWith('.jpeg') ||
        pathStr.endsWith('.png');
  }

  Future<void> _openDocument(BuildContext context) async {
    final fileUrl = doc.path;
    if (fileUrl != null && fileUrl.isNotEmpty) {
      final uri = Uri.parse(fileUrl);
      try {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open document: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No document URL available'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Padding(
        padding: EdgeInsets.all(16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    doc.name ?? "Document Preview",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff121212),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: Colors.grey),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Document Preview Area
            Container(
              height: 300.h,
              decoration: BoxDecoration(
                color: const Color(0xfff6f6f6),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: const Color(0xffececec)),
              ),
              clipBehavior: Clip.antiAlias,
              child: _isImage && doc.path != null
                  ? CachedNetworkImage(
                      imageUrl: doc.path!,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      errorWidget: (context, url, error) => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.image_not_supported, size: 64, color: Colors.grey),
                          SizedBox(height: 8.h),
                          Text("Failed to load image preview", style: AppTextStyle.style(fontSize: 12.sp, color: Colors.grey)),
                        ],
                      ),
                      fit: BoxFit.contain,
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.picture_as_pdf_rounded,
                          size: 72.sp,
                          color: const Color(0xffDB0F00),
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          doc.name ?? "Document",
                          textAlign: TextAlign.center,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff121212),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "PDF File Type",
                          style: AppTextStyle.style(
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
            ),
            SizedBox(height: 20.h),

            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _openDocument(context),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text("Open file"),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xffbf816c)),
                      foregroundColor: const Color(0xffbf816c),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Obx(() {
                    final isDownloading = controller.downloadingStates[doc.id] ?? false;
                    final progress = controller.downloadProgress[doc.id] ?? 0.0;

                    return isDownloading
                        ? Container(
                            height: 44.h,
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 20.h,
                                  width: 20.w,
                                  child: CircularProgressIndicator(
                                    value: progress > 0 ? progress : null,
                                    strokeWidth: 2,
                                    color: AppColors.btnColor,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Text(
                                  progress > 0
                                      ? "${(progress * 100).toStringAsFixed(0)}%"
                                      : "Saving...",
                                  style: AppTextStyle.style(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.btnColor,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ElevatedButton.icon(
                            onPressed: () {
                              controller.downloadDocument(doc, context);
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.download),
                            label: const Text("Download"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.btnColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                          );
                  }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
