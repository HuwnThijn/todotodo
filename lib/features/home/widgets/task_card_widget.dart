import 'package:flutter/material.dart';

import '../../../core/contants/contant.dart';
import '../../../core/theme/colors.dart';

class TaskCardWidget extends StatelessWidget {
  const TaskCardWidget({
    super.key,
    required this.title,
    this.startTime = '10:00 AM',
    this.endTime = '11:30 AM',
    this.category = 'WORK',
    this.categoryColor = const Color(0xFFFF7A00),
    this.progress = 0.5,
    this.avatars = const [],
    this.extraAvatarCount = 3,
    this.onTap,
  });

  final String title;
  final String startTime;
  final String endTime;
  final String category;
  final Color categoryColor;
  final double progress;
  final List<String> avatars;
  final int extraAvatarCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Constants.popupPaddingContent),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Constants.itemRadius),
          color: AppColors.backgroundLight,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 2),
              blurRadius: 8,
              color: AppColors.backgroundDark.withOpacity(0.08),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Orange left indicator bar
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: categoryColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              // Main content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title row with category tag
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Category tag
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: categoryColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            category,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: categoryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Time row
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 16,
                          color: AppColors.info,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$startTime - $endTime',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppColors.info,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Avatar row and progress
                    Row(
                      children: [
                        // Avatar stack
                        _buildAvatarGroup(),
                        const Spacer(),
                        // Progress indicator
                        _buildProgressIndicator(context),
                      ],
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

  Widget _buildAvatarGroup() {
    const double avatarSize = 32;
    const double overlap = 12;

    // Default avatars if none provided
    final displayAvatars = avatars.isNotEmpty
        ? avatars.take(2).toList()
        : ['avatar1', 'avatar2'];

    return SizedBox(
      height: avatarSize,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width:
                (displayAvatars.length * (avatarSize - overlap)) +
                overlap +
                (extraAvatarCount > 0 ? avatarSize - overlap + overlap : 0),
            child: Stack(
              children: [
                // First avatar
                Positioned(
                  left: 0,
                  child: _buildAvatar(
                    avatarSize,
                    'https://i.pravatar.cc/150?img=1',
                  ),
                ),
                // Second avatar
                if (displayAvatars.length > 1)
                  Positioned(
                    left: avatarSize - overlap,
                    child: _buildAvatar(
                      avatarSize,
                      'https://i.pravatar.cc/150?img=2',
                    ),
                  ),
                // Extra count badge
                if (extraAvatarCount > 0)
                  Positioned(
                    left: (displayAvatars.length) * (avatarSize - overlap),
                    child: Container(
                      width: avatarSize,
                      height: avatarSize,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Center(
                        child: Text(
                          '+$extraAvatarCount',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(double size, String imageUrl) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(BuildContext context) {
    final percentage = (progress * 100).toInt();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$percentage%',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 80,
          height: 6,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.info),
            ),
          ),
        ),
      ],
    );
  }
}
