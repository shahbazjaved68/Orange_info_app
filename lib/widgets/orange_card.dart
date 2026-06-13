import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/orange_model.dart';
import '../utils/constants.dart';

class OrangeCard extends StatelessWidget {
  final Orange orange;
  final VoidCallback onTap;

  const OrangeCard({
    super.key,
    required this.orange,
    required this.onTap,
  });

  bool get _hasValidImage =>
      orange.imagePath.isNotEmpty && orange.imagePath.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppConstants.cardElevation,
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
        vertical: AppConstants.paddingSmall,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
      ),
      color: AppConstants.cardColor,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= IMAGE =================
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.borderRadiusMedium),
                topRight: Radius.circular(AppConstants.borderRadiusMedium),
              ),
              child: SizedBox(
                height: AppConstants.cardImageHeight,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Image OR fallback icon
                    _hasValidImage
                        ? Image.asset(
                            orange.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return _buildFallback();
                            },
                          )
                        : _buildFallback(),

                    // Gradient overlay
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            // ignore: deprecated_member_use
                            Colors.black.withOpacity(0.1),
                            // ignore: deprecated_member_use
                            Colors.black.withOpacity(0.4),
                          ],
                        ),
                      ),
                    ),

                    // Season badge
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          // ignore: deprecated_member_use
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              // ignore: deprecated_member_use
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              size: 14,
                              color: AppConstants.primaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              orange.session.split(' ').first,
                              style: GoogleFonts.openSans(
                                fontSize: AppConstants.smallTextSize,
                                fontWeight: FontWeight.w600,
                                color: AppConstants.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ID badge
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          // ignore: deprecated_member_use
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '#${orange.id}',
                          style: GoogleFonts.openSans(
                            fontSize: AppConstants.smallTextSize,
                            fontWeight: FontWeight.bold,
                            color: AppConstants.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= CONTENT =================
            Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    orange.name,
                    style: GoogleFonts.poppins(
                      fontSize: AppConstants.headingSize,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Description
                  Text(
                    orange.description,
                    style: GoogleFonts.openSans(
                      fontSize: AppConstants.bodySize,
                      color: AppConstants.textSecondary,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),

                  // Location
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: AppConstants.iconSizeSmall,
                        color: AppConstants.primaryColor,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          orange.location.split(',').take(2).join(','),
                          style: GoogleFonts.openSans(
                            fontSize: AppConstants.captionSize,
                            color: AppConstants.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Season
                  Row(
                    children: [
                      const Icon(
                        Icons.wb_sunny,
                        size: AppConstants.iconSizeSmall,
                        color: AppConstants.accentColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        orange.session,
                        style: GoogleFonts.openSans(
                          fontSize: AppConstants.captionSize,
                          color: AppConstants.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(
                            'View Details',
                            style: GoogleFonts.openSans(
                              fontSize: AppConstants.captionSize,
                              color: AppConstants.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 14,
                            color: AppConstants.primaryColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= FALLBACK UI =================
  Widget _buildFallback() {
    return Container(
      // ignore: deprecated_member_use
      color: AppConstants.secondaryColor.withOpacity(0.15),
      child: const Center(
        child: Icon(
          Icons.local_florist,
          size: 70,
          color: Colors.grey,
        ),
      ),
    );
  }
}
