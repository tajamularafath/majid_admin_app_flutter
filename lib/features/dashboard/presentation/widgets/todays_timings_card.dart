import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../theme/app_colors.dart';

class TodaysTimingsCard extends StatelessWidget {
  const TodaysTimingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Today\'s Timings',
              style: GoogleFonts.playfairDisplay(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                'October 24, 2023',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              _buildTimingItem(
                name: 'Fajr',
                start: '05:12 AM',
                iqamah: '05:30',
                icon: Icons.brightness_5_outlined,
                isHighlight: true,
              ),
              _buildDivider(),
              _buildTimingItem(
                name: 'Dhuhr',
                start: '12:45 PM',
                iqamah: '01:15',
                icon: Icons.wb_sunny_outlined,
              ),
              _buildDivider(),
              _buildTimingItem(
                name: 'Asr',
                start: '04:20 PM',
                iqamah: '04:45',
                icon: Icons.wb_twighlight,
              ),
              _buildDivider(),
              _buildTimingItem(
                name: 'Maghrib',
                start: '06:32 PM',
                iqamah: '06:37',
                icon: Icons.wb_twilight,
              ),
              _buildDivider(),
              _buildTimingItem(
                name: 'Isha',
                start: '07:55 PM',
                iqamah: '08:15',
                icon: Icons.nights_stay_outlined,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.borderColor.withOpacity(0.5),
      indent: 20,
      endIndent: 20,
    );
  }

  Widget _buildTimingItem({
    required String name,
    required String start,
    required String iqamah,
    required IconData icon,
    bool isHighlight = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isHighlight ? AppColors.highlightGreen : Colors.transparent,
        borderRadius: BorderRadius.circular(20), // Only rounds corners if it's top/bottom, but transparent otherwise
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: isHighlight ? AppColors.primaryGreen : AppColors.textSecondary,
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Starts at $start',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                iqamah,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isHighlight ? AppColors.primaryGreen : AppColors.textPrimary,
                ),
              ),
              Text(
                'IQAMAH',
                style: GoogleFonts.inter(
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
