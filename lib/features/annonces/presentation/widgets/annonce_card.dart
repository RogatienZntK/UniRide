import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class AnnonceCard extends StatelessWidget {
  final Color accentColor;
  final String badgeLabel;
  final String time;
  final String title;
  final String description;
  final String confirmationText;
  final VoidCallback? onTap;
  final VoidCallback? onConfirm;

  const AnnonceCard({
    super.key,
    required this.accentColor,
    required this.badgeLabel,
    required this.time,
    required this.title,
    required this.description,
    required this.confirmationText,
    this.onTap,
    this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border(
            left: BorderSide(
              color: accentColor,
              width: 4,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7ED),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          size: 13,
                          color: AppColors.orange,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          badgeLabel,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray400,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              /// TITLE
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray800,
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 10),

              /// DESCRIPTION
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: AppColors.gray600,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 20),

              /// FOOTER
              Row(
                children: [
                  /// AVATARS
                  Row(
                    children: [
                      _buildAvatar('JD'),
                      Transform.translate(
                        offset: const Offset(-8, 0),
                        child: _buildAvatar('MK'),
                      ),
                    ],
                  ),

                  Transform.translate(
                    offset: const Offset(-4, 0),
                    child: Text(
                      confirmationText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                  ),

                  const Spacer(),

                  GestureDetector(
                    onTap: onConfirm,
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 20,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'Confirmer',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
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

  Widget _buildAvatar(String initials) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: AppColors.greenLight,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w700,
            color: AppColors.green,
          ),
        ),
      ),
    );
  }
}