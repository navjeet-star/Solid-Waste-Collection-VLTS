import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vlts_swc/common_utils/DateTimeUtils.dart';
import 'package:vlts_swc/core/app_locale.dart';
import 'package:vlts_swc/core/theme/CustomColorScheme.dart';
import 'package:vlts_swc/features/home/modules/supervisorReports/DailyReporting/daily_reporting_view_model.dart';
import 'package:vlts_swc/widgets/common_outlined_button.dart';
import 'package:vlts_swc/widgets/common_simple_dropdown.dart';
import 'package:vlts_swc/widgets/common_text.dart';
import 'package:vlts_swc/widgets/common_text_field.dart';

/// Step 4: Ward, Location Name, and Photo Upload with thumbnail preview & removal.
class StepFourScreen extends StatelessWidget {
  final DailyReportingViewModel viewModel;

  const StepFourScreen({super.key, required this.viewModel});

  Future<void> _showUploadSourceSheet(BuildContext context) async {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CommonText(
                text: strings.uploadPhoto,
                prefixIcon: Icons.add_a_photo_rounded,
                fontSize: 15,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CommonOutlinedButton(
                      text: strings.camera,
                      icon: Icons.camera_alt_rounded,
                      height: 46,
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        viewModel.addPhoto('Camera');
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CommonOutlinedButton(
                      text: strings.gallery,
                      icon: Icons.photo_library_rounded,
                      height: 46,
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        viewModel.addPhoto('Gallery');
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _previewPhoto(
    BuildContext context,
    DailyReportPhoto photo,
  ) async {
    final colorScheme = Theme.of(context).colorScheme;
    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      photo.name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      photo.source == 'Camera'
                          ? Icons.camera_alt_rounded
                          : Icons.photo_rounded,
                      size: 48,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${photo.source} • ${DateTimeUtils.formatTime(photo.capturedAt)}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CommonText(
            text: strings.selectYourWard,
            prefixIcon: Icons.location_city_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          Obx(
            () => CommonSimpleDropdown<String>(
              value: viewModel.selectedWard.value,
              items: viewModel.wardOptions,
              hintText: strings.selectYourWard,
              prefixIcon: Icons.location_on_outlined,
              height: 48,
              backgroundColor: colorScheme.surface,
              borderColor: colorScheme.outline.withValues(alpha: 0.4),
              onChanged: (value) => viewModel.selectedWard.value = value,
            ),
          ),
          const SizedBox(height: 14),
          CommonText(
            text: strings.locationName,
            prefixIcon: Icons.place_rounded,
            isRequired: true,
          ),
          const SizedBox(height: 6),
          CommonTextField(
            controller: viewModel.locationController,
            hintText: strings.enterLocationName,
            prefixIcon: Icons.place_outlined,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 16),
          CommonText(
            text: strings.uploadPhoto,
            prefixIcon: Icons.add_a_photo_rounded,
          ),
          const SizedBox(height: 8),
          CommonOutlinedButton(
            text: strings.uploadPhoto,
            icon: Icons.camera_alt_outlined,
            height: 46,
            onPressed: () => _showUploadSourceSheet(context),
          ),
          Obx(() {
            final photos = viewModel.uploadedPhotos;
            if (photos.isEmpty) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 14),
                Text(
                  '${strings.uploadedPhotos} (${photos.length})',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: photos.map((photo) {
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        InkWell(
                          onTap: () => _previewPhoto(context, photo),
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 84,
                            height: 84,
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color:
                                    colorScheme.primary.withValues(alpha: 0.25),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  photo.source == 'Camera'
                                      ? Icons.camera_alt_rounded
                                      : Icons.photo_rounded,
                                  size: 26,
                                  color: colorScheme.primary,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  photo.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w600,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: -6,
                          right: -6,
                          child: InkWell(
                            onTap: () => viewModel.removePhoto(photo.id),
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: colorScheme.error,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close_rounded,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
