import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../theme/app_colors.dart';
import '../widgets/prayer_time_card.dart';
import '../widgets/auto_update_notice.dart';
import '../widgets/display_status_card.dart';

class PrayersScreen extends StatelessWidget {
  const PrayersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundCream,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.settings_input_antenna, color: AppColors.primaryGreen, size: 24),
            const SizedBox(width: 12),
            Text(
              'Terra Admin',
              style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AppColors.textSecondary),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 8),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.statusGreen,
              child: Text(
                'AD',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryGreen,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Prayer Time Editor',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Update the daily Azaan and Iqamah timings for\nyour congregation.',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              
              const PrayerTimeCard(
                prayerName: 'Fajr',
                icon: Icons.brightness_5_outlined,
                azaanTime: '05:12 AM',
                iqamahTime: '05:45 AM',
              ),
              const PrayerTimeCard(
                prayerName: 'Dhuhr',
                icon: Icons.wb_sunny_outlined,
                azaanTime: '12:24 PM',
                iqamahTime: '01:15 PM',
              ),
              const PrayerTimeCard(
                prayerName: 'Asr',
                icon: Icons.wb_twighlight,
                azaanTime: '03:45 PM',
                iqamahTime: '04:15 PM',
              ),
              const PrayerTimeCard(
                prayerName: 'Maghrib',
                icon: Icons.wb_twilight,
                azaanTime: '06:32 PM',
                iqamahTime: '06:40 PM',
              ),
              const PrayerTimeCard(
                prayerName: 'Isha',
                icon: Icons.nights_stay_outlined,
                azaanTime: '07:55 PM',
                iqamahTime: '08:30 PM',
              ),
              const PrayerTimeCard(
                prayerName: 'Jumma',
                icon: Icons.mosque_outlined,
                azaanTime: '01:00 PM',
                iqamahTime: '01:30 PM',
                azaanLabel: 'SERMON START',
                iqamahLabel: 'PRAYER TIME',
              ),
              
              const SizedBox(height: 8),
              const AutoUpdateNotice(),
              const CurrentDisplayStatusCard(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
